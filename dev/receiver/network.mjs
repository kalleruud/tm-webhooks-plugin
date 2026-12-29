import { isIPv4 } from 'node:net'
import { networkInterfaces } from 'node:os'

function localIPv4(address) {
  if (!isIPv4(address)) return false
  const [a, b] = address.split('.').map(Number)
  return (
    a === 10 ||
    (a === 172 && b >= 16 && b <= 31) ||
    (a === 192 && b === 168) ||
    (a === 169 && b === 254) ||
    (a === 100 && b >= 64 && b <= 127)
  )
}

function masked(address, mask) {
  return address
    .split('.')
    .map((part, i) => Number(part) & mask[i])
    .join('.')
}

// Bind one interface only. Do not expose the recorder on public adapters.
export function selectNetwork(requested, interfaces = networkInterfaces()) {
  const loopback = {
    host: '127.0.0.1',
    subnet: '127.0.0.1',
    accepts: address => address === '127.0.0.1',
  }
  if (requested === loopback.host) return loopback
  const candidates = []
  for (const [name, entries] of Object.entries(interfaces)) {
    for (const { address, netmask, internal } of entries ?? []) {
      if (internal || !localIPv4(address) || !isIPv4(netmask)) continue
      const virtual =
        /^(docker|br-[\da-f]{12}|veth|virbr|vbox|vmnet|vethernet)/i.test(name)
      const score = virtual
        ? 3
        : address.startsWith('169.254.')
          ? 2
          : address.startsWith('100.')
            ? 1
            : 0
      candidates.push({ address, netmask, score })
    }
  }
  const selected =
    requested === undefined
      ? candidates.sort((a, b) => a.score - b.score)[0]
      : candidates.find(c => c.address === requested)
  if (!selected) {
    if (requested !== undefined)
      throw new Error(
        'Use --host with a private IPv4 address assigned to this machine or 127.0.0.1'
      )
    return loopback
  }
  const { address: host, netmask } = selected
  const mask = netmask.split('.').map(Number)
  const base = masked(host, mask)
  const prefix = mask.reduce(
    (n, part) => n + part.toString(2).replaceAll('0', '').length,
    0
  )
  return {
    host,
    subnet: base + '/' + prefix,
    accepts: address => localIPv4(address) && masked(address, mask) === base,
  }
}

export function receiverUrls({ host, tcpPort, httpPort }) {
  return {
    diagnostics: 'tcp://' + host + ':' + tcpPort,
    webhook: 'http://' + host + ':' + httpPort + '/webhook',
  }
}
