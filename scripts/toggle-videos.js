#!/usr/bin/env node

import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Video mapping: Add your video mappings here
// Format: 'filename-without-extension': 'video-id-or-url'
const videoMapping = {
  // Example:
  // 'example-video': 'https://example.com/video.mp4',
};

const slidesPath = path.join(__dirname, '..', 'slides.md');

function toggleVideos(mode) {
  if (!fs.existsSync(slidesPath)) {
    console.error('❌ slides.md not found!');
    process.exit(1);
  }

  let content = fs.readFileSync(slidesPath, 'utf8');

  if (mode === 'offline') {
    console.log('🔄 Switching to offline (local) videos...');

    Object.entries(videoMapping).forEach(([filename, videoUrl]) => {
      const onlinePattern = new RegExp(
        `<source src="${videoUrl.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}" type="video/mp4" />`,
        'g'
      );
      const offlinePattern = new RegExp(
        `<!-- <source src="\\./assets/${filename}\\.mp4" type="video/mp4" /> -->`,
        'g'
      );

      content = content.replace(onlinePattern,
        `<!-- <source src="${videoUrl}" type="video/mp4" /> -->`
      );

      content = content.replace(offlinePattern,
        `<source src="./assets/${filename}.mp4" type="video/mp4" />`
      );
    });

  } else if (mode === 'online') {
    console.log('🌐 Switching to online (CDN) videos...');

    Object.entries(videoMapping).forEach(([filename, videoUrl]) => {
      const offlinePattern = new RegExp(
        `<source src="\\./assets/${filename}\\.mp4" type="video/mp4" />`,
        'g'
      );
      const onlinePattern = new RegExp(
        `<!-- <source src="${videoUrl.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}" type="video/mp4" /> -->`,
        'g'
      );

      content = content.replace(offlinePattern,
        `<!-- <source src="./assets/${filename}.mp4" type="video/mp4" /> -->`
      );

      content = content.replace(onlinePattern,
        `<source src="${videoUrl}" type="video/mp4" />`
      );
    });

  } else {
    console.error('❌ Invalid mode. Use "online" or "offline"');
    process.exit(1);
  }

  fs.writeFileSync(slidesPath, content);
  console.log(`✅ Successfully switched to ${mode} mode!`);
}

function addCommentedSources() {
  console.log('🔄 Adding commented local sources...');

  let content = fs.readFileSync(slidesPath, 'utf8');

  Object.entries(videoMapping).forEach(([filename, videoUrl]) => {
    const pattern = new RegExp(
      `(<source src="${videoUrl.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}" type="video/mp4" />)(?!\\s*<!-- <source src="\\./assets/${filename}\\.mp4")`,
      'g'
    );

    content = content.replace(pattern,
      `$1\n  <!-- <source src="./assets/${filename}.mp4" type="video/mp4" /> -->`
    );
  });

  fs.writeFileSync(slidesPath, content);
  console.log('✅ Added commented local sources!');
}

const args = process.argv.slice(2);
const command = args[0];

switch (command) {
  case 'online':
    toggleVideos('online');
    break;
  case 'offline':
    toggleVideos('offline');
    break;
  case 'setup':
    addCommentedSources();
    break;
  default:
    console.log(`
🎬 Video Source Toggle Script

Usage:
  node scripts/toggle-videos.js <command>

Commands:
  setup     Add commented local sources to all videos
  online    Switch to online (CDN) videos
  offline   Switch to offline (local) videos

Examples:
  npm run videos:setup    # Add commented sources
  npm run videos:online   # Use CDN videos
  npm run videos:offline  # Use local videos

Note: Add your video mappings to the videoMapping object in the script.
`);
    break;
}

