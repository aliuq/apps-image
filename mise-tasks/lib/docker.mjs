import { basename } from 'node:path'

export function getDefaultTag(context, variant) {
  const suffix = variant === 'latest' ? '' : `-${variant}`
  return `${basename(context)}:local${suffix}`
}
