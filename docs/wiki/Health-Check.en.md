🌐 [中文](Health-Check) · [English](Health-Check.en)

# 🩺 Health Check · Details · Diagnostics

Footer entry points:

| Entry | Purpose | When to use |
|---|---|---|
| **体检** (Health Check) | Browser-like path: reachability, egress IP, WebRTC, DNS, captcha, speed | Offline, proxy not working, check egress |
| **详情** (Details) | Current state: local IP, proxy mode, VPN/TUN, NICs, routes, DNS | Check where traffic goes |
| **诊断** (Diagnostics) | Diagnostic report export, config card, glossary | Reporting an issue |

## Health Check

Open 「体检」. Checks start automatically; press 「重新体检一次」 to run again.

![Health Check while running](images/copy-clean-inspect.png)

Sections:

1. **Can you get online (including campus systems?)** — probes public sites (Google / Brave / DuckDuckGo / Bing / Baidu) plus academic / OA / mail; attributes failures to DNS → TCP → TLS → HTTP
2. **Egress IP** — multiple sources (Cloudflare / ipify / ifconfig.me) with flags; warns if sources disagree
3. **Cloudflare location** — country and datacenter
4. **WebRTC (STUN)** — self-implemented STUN probe for the browser-visible public IP; no reply often means UDP is blocked (no leak)
5. **DNS leak** — compares system DNS egress vs public DNS egress; explains `198.18.x.x` fake-IP when proxy-managed
6. **Captcha reachability** — reCAPTCHA / local mirrors / Turnstile / Cloudflare challenge page
7. **IP purity** — residential/ISP, datacenter, mobile, unknown; shows location, ASN, type, notes
8. **Bandwidth three-way test** — direct / default egress (proxy) / local proxy; auto-detects proxy port
9. **Open campus portal** — bottom link if portal URL captured

![Health Check results](images/04-inspect.png)

## Network Details

Open 「详情」. 「刷新一下」 re-reads state.

- **Local IP**
- **Proxy mode** — direct / rule split / global / TUN on but no default route / unknown; says whether it matches your proxy app setting
- **VPN / TUN** — lists utun interfaces and status; shows default route, auth-traffic interface, physical adapter, link-local address and factory MAC
- **Route & DNS** — default route, next-hop gateway, system DNS; explains fake-IP
- Bottom: 「复制全部信息」 and 「关闭」

![Network Details page](images/05-detail.png)

## Diagnostics & export

Open 「诊断」 (Developer toolbox):

- **抓取实际认证网页** — read-only GET (no credentials submitted); records URL, title, form, scripts and saves HTML locally
- **导出诊断报告文件…** — writes a `.txt` with interface states, routes and logs; Finder reveals it
- **把诊断内容复制到剪贴板**
- **复制我的网络参数卡** — network config only, no password; import in Settings
- **术语 glossary** — plain-language explanation of DNS, gateway, TUN, MAC, utun, fake-IP, etc.

Diagnostics are redacted automatically (account `stu***`, MAC first three octets only). Still review before posting publicly. See [Privacy](Privacy.en).
