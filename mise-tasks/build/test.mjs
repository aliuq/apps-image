#!/usr/bin/env bun
// [MISE] description="Run an image smoke test without rebuilding"
// [USAGE] arg "<context>" help="Application directory, e.g. apps/openclaw"
// [USAGE] arg "[variant]" default="latest" help="Image variant"
// [USAGE] flag "--image <tag>" help="Override the local image tag"

import process from 'node:process'
import { findTestScript } from '../../action/src/file.ts'
import { getDefaultTag } from '../lib/docker.mjs'
import { exec } from '../lib/utils.mjs'

async function main() {
  const { usage_context: context, usage_variant: variant, usage_image: image } = process.env
  const script = await findTestScript(context, variant)
  if (!script) {
    console.error(`No test script for ${context} (${variant})`)
    process.exit(1)
  }

  process.exitCode = await exec('bash', [`./${script}`, image || getDefaultTag(context, variant)], null, context)
}

main().catch((error) => {
  console.error(error.message)
  process.exitCode = 1
})
