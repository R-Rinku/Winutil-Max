// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';
import { siteLinks } from './src/site-links.ts';

// https://astro.build/config
export default defineConfig({
	site: 'https://winutil.rinkurapria.dev',
	integrations: [
		starlight({
			title: 'WinUtil-MAX',
			description: 'Install apps, apply tweaks, run fixes, manage Windows updates, and use dual-boot MAX tools — all from one portable PowerShell script.',
			logo: {
				src: './src/assets/branding/navlogo.png',
				replacesTitle: true,
			},
			favicon: '/favicon.png',
			head: [
				{ tag: 'link', attrs: { rel: 'icon', type: 'image/png', sizes: '48x48', href: '/favicon-48x48.png' } },
				{ tag: 'link', attrs: { rel: 'icon', type: 'image/png', sizes: '192x192', href: '/favicon.png' } },
				{ tag: 'link', attrs: { rel: 'shortcut icon', href: '/favicon.ico' } },
				{ tag: 'link', attrs: { rel: 'apple-touch-icon', sizes: '180x180', href: '/apple-touch-icon.png' } },
				{ tag: 'meta', attrs: { name: 'theme-color', content: '#0D111A' } },
				{ tag: 'meta', attrs: { property: 'og:type', content: 'website' } },
				{ tag: 'meta', attrs: { property: 'og:site_name', content: 'WinUtil-MAX' } },
				{ tag: 'meta', attrs: { property: 'og:image', content: 'https://winutil.rinkurapria.dev/social-preview.png' } },
				{ tag: 'meta', attrs: { property: 'og:image:width', content: '1200' } },
				{ tag: 'meta', attrs: { property: 'og:image:height', content: '630' } },
				{ tag: 'meta', attrs: { name: 'twitter:card', content: 'summary_large_image' } },
				{ tag: 'meta', attrs: { name: 'twitter:image', content: 'https://winutil.rinkurapria.dev/social-preview.png' } },
				{
					tag: 'script',
					attrs: { type: 'application/ld+json' },
					content: JSON.stringify({
						'@context': 'https://schema.org',
						'@type': 'WebSite',
						name: 'WinUtil-MAX',
						url: 'https://winutil.rinkurapria.dev',
						description: 'Free open-source WinUtil Pro alternative for Windows 10 and 11 setup, debloat, custom ISO creation, dual-boot BitLocker, and OneDrive exclusions.',
						publisher: {
							'@type': 'Person',
							name: 'Rinku Rapria',
							url: 'https://www.rinkurapria.dev',
						},
					}),
				},
				{
					tag: 'script',
					attrs: {
						defer: true,
						src: 'https://api.rinkurapria.dev/u/script.js',
						'data-host-url': 'https://api.rinkurapria.dev/u',
						'data-website-id': 'bdd70027-2ed4-4d66-a6fa-0f296359af6b',
					},
				},
			],
			social: [
				{ icon: 'github', label: 'GitHub', href: 'https://github.com/R-Rinku/winutil-max' },
			],
			// Global theme overrides (colors, fonts, landing-page section styles).
			customCss: ['./src/styles/theme.css'],
			// Custom component overrides, all under src/components/.
			components: {
				ThemeProvider: './src/components/ThemeProvider.astro',
				Header: './src/components/Header.astro',
				Hero: './src/components/Hero.astro',
				Footer: './src/components/Footer.astro',
			},
			editLink: {
				baseUrl: 'https://github.com/R-Rinku/winutil-max/edit/main/docs/',
			},
			// Sidebar groups, top to bottom: User Guide, Code Reference, Help.
			sidebar: [
				{
					label: 'User Guide',
					items: [
						{ label: 'Overview', slug: 'guides' },
						{ label: 'Getting Started', slug: 'guides/getting-started' },
						{ label: 'Applications', slug: 'guides/application' },
						{ label: 'Tweaks', slug: 'guides/tweaks' },
						{ label: 'Features', slug: 'guides/features' },
						{ label: 'Updates', slug: 'guides/updates' },
						{ label: 'Automation', slug: 'guides/automation' },
						{ label: 'Win11 Creator', slug: 'guides/win11creator' },
						{ label: 'MAX Exclusive', slug: 'guides/max' },
					],
				},
				{
					label: 'Code Reference',
					items: [
						{ label: 'Architecture & Design', slug: 'code-reference/architecture' },
						{ label: 'Issue Triage Commands', slug: 'code-reference/issue-triage' },
						{ label: 'Tweaks Reference', items: [{ autogenerate: { directory: 'code-reference/tweaks' } }] },
						{ label: 'Features Reference', items: [{ autogenerate: { directory: 'code-reference/features' } }] },
					],
				},
				{
					label: 'Help',
					items: [
						{ label: 'FAQ', slug: 'faq' },
						{ label: 'Known Issues', slug: 'knownissues' },
						{ label: 'Contributing', slug: 'contributing' },
						{ label: siteLinks.forums.label, link: siteLinks.forums.href, attrs: { target: '_blank', rel: 'noreferrer' } },
					],
				},
				{ label: siteLinks.store.label, link: siteLinks.store.href, attrs: { target: '_blank', rel: 'noreferrer' } },
			],
		}),
	],
});
