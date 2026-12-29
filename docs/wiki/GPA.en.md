🌐 [中文](GPA) · [English](GPA.en)

# 🎓 GPA / admission calculator

A companion web tool that organizes JLU major plans for 2022–2026 and calculates GPA / recommendation targets.

Web entry: [https://yzsm385.github.io/JLUGate/](https://yzsm385.github.io/JLUGate/) — click 「打开 GPA / 推免计算器」 to pick college and major.

## From the app

1. Click the 「GPA / 推免测算」 card on the main panel
2. If the app recognizes your college/year:
   - view the year (e.g. 2025级), pick a major, click 「进入计算器 →」
3. If not recognized:
   - 「手动选择」 search for your college, or 「自动识别」 retry by student ID
   - Graduate / PhD accounts only have name + 2-digit year; select the college once manually and it is remembered
   - Or choose everything on the website
4. Use 「直接打开 GPA 网站（自己选）」 to skip the app pre-selection

## On the website

- The site home is now a product landing page; use 「打开 GPA / 推免计算器」 or nav 「推免计算器」
- Pick college → major → year (2022–2026), or paste a student ID / email prefix and click 「识别学院」
- Buttons: 「手动选」「刷新方案库」「导入方案」; then 「进入计算器」
- In the course list, tick courses you actually took, enter percentage or GPA per course; GPA updates live
- Options: 「只看前三年（大四不计入保研）」「显示不计入课程」「全选必修」「下载本专业方案」「清空勾选」
- The top year switch changes 2022–2026 plans; selections and grades are stored per plan in browser local storage
- Dedicated calculators: [Software Engineering](https://yzsm385.github.io/JLUGate/software.html), [Computer Science](https://yzsm385.github.io/JLUGate/computer.html)

## Account format rules

| Type | Email prefix | Recognized |
|---|---|---|
| Undergraduate | name pinyin + 4 digits (2-digit major + 2-digit year), e.g. `zhangcyy2122` | college + year |
| Graduate / PhD | name pinyin + 2-digit year, e.g. `zhangcyy23` | year only; college manual |
| Staff | full pinyin name (optional suffix) | college manual |

- 8-digit student IDs encode college code + year; 4 digits only infer year
- Graduate/PhD prefixes contain no college code; the latest app accepts them and fills the year

## Data notes

- 48 colleges, 1030 major plans for 2022–2026
- Up to class of 2025 uses banded GPA; class of 2026 onward uses continuous GPA (0.1 steps)
- Rules are for reference only; follow your college's current notice
- Grades and ticks stay in your browser; use 「下载本专业方案」 to back them up
- Data sources & lines: [gpa/README.md](https://github.com/yzsm385/JLUGate/blob/main/gpa/README.md)
