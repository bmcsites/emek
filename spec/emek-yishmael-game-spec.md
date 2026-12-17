# עמק ישמעאל והבוף הנעלם
## מסמך אפיון משחק (Game Design Document)

**גרסה:** 0.6 — הדירה של סאלי ותו | **תאריך:** 17.12.2026  
**מטרה:** ריכוז התכנון שנשמר בשיחות הקודמות, והכנת בסיס להשלמת האפיון מתוך הפרויקט הקיים באמצעות Codex.

> זהו מסמך משוחזר, ולא המסמך המקורי המלא. שם המשחק נכתב לפי התיקון האחרון של המשתמש; בשיחות קודמות הופיע גם השם „עמק ישמעאל והסוף הנעלם”. יש לאמת את השם הסופי ואת כל פרטי העלילה מול הפרויקט והיוצר.

**לקריאה ראשונה** — פרק 11 מרכז את הממצאים העדכניים. רשימת הדמויות נמצאת בסעיף 4.1. לאחר פרק 11 מופיעים שלושה נספחים מפורטים.

### מקרא
- **מתועד** — מידע שנשמר מהשיחות הקודמות.
- **מוצע** — תכנון להמשך, טרם אושר או אומת מול הקוד.
- **להשלמה** — מידע שחסר ויש לחלץ מהפרויקט או לברר עם היוצר.

---

## 1. חזון המשחק

**מתועד:** משחק הרפתקה המשלב חקירה ותנועה בעולם תלת־ממדי, מפגשים עם דמויות במרחבים דו־ממדיים, דיאלוגים, חידות ומיני־משחקים. מתחם מעונות הוא המרחב המרכזי שממנו עוברים לחדרים ולמפגשים.

מטרת הפיתוח היא לספק חוויה בעלת זהות מקורית, עולם עקבי, תנועה טבעית של הדמויות ורמה גרפית מלוטשת. היוצר אחראי לקונספט, לעלילה, למשאבים ולהחלטות העיצוב; סוכני AI מבצעים את מרבית המימוש הטכני, חיבור המשאבים, הבדיקות ושיפור המשחק.

**להשלמה:** קהל היעד, הטון והז'אנר המדויקים, תקופת ההתרחשות, דמות השחקן, עלילת המשחק, משמעות „הבוף”, מטרת העל, תנאי סיום, משך המשחק, שפות, פלטפורמות הפצה וסגנון המצלמה.

## 2. מבנה המשחק והמרחבים

### 2.1 מתחם המעונות — עולם 3D

**מתועד:**
- מספר מבנים במתחם.
- חצר, שטחי דשא וחניה.
- תנועה במרחב באמצעות דמות השחקן.
- אינטראקציה עם אובייקטים ודלתות לצורך מעבר לחדרים ולמפגשים.
- מרבית ממשק החוץ וה-HUD כבר פותחו לפי דיווח המשתמש באוקטובר 2026.

**להשלמה:** מפת המתחם, שמות ומספרי המבנים, מיקום החדרים, נקודות התחלה וחזרה, גודל העולם, אופן השליטה, התנגשות, מצלמה, ניווט וגבולות המפה. יש לתעד את מצב המודלים והטקסטורות הקיימים.

### 2.2 חדרים ומפגשים — עולם 2D, למעט חדר 515 התלת־ממדי

**מתועד:** כניסה לחדר או אינטראקציה מתאימה במתחם מובילה לסצנה דו־ממדית שבה ניתן לקיים דיאלוגים, לפגוש דמויות ולהפעיל חידות ומיני־משחקים. לאחר מכן ניתן לחזור למרחב המרכזי.

**מוצע:** להפריד את התוכן של כל חדר מהתשתית המשותפת, כך שהוספת חדר חדש לא תחייב שכפול קוד של דיאלוגים, מעבר, HUD או ניהול מצבים.

**להשלמה:** האם כל החדרים בנויים באותה תבנית, סוג הסצנות הדו־ממדיות, רקעים, טריגרים, פריטים אינטראקטיביים, תנאי כניסה, יציאה, ביקור חוזר ומצב החדר לאחר השלמתו.

## 3. לולאת המשחק

הזרימה הבאה משקפת את הארכיטקטורה שתוכננה; אין להסיק ממנה סדר עלילתי מחייב:

```mermaid
flowchart TD
    A["חקירה במתחם המעונות (3D)"] --> B["אינטראקציה עם דלת או אובייקט"]
    B --> C["כניסה לחדר או מפגש (2D)"]
    B --> R515["חדר 515 (3D)"]
    R515 --> H
    C --> D["דיאלוג עם דמות"]
    D --> E{"המשך המפגש לפי התוכן"}
    E -->|חידה או מיני-משחק| F["הפעלת האתגר"]
    E -->|ללא אתגר| G["עדכון מצב לפי הצורך"]
    F --> G
    G --> H["חזרה למתחם 3D"]
    H --> A
```

**להשלמה:** סדר ההתקדמות, תלות בין חדרים, משימות חובה ורשות, התנהגות בכישלון, רמזים, תגמולים, תנאי פתיחת אזורים והתקדמות העלילה.

## 4. עלילה ודמויות

### 4.1 רשימת הדמויות המרכזית

הרשימה מסודרת לפי מקור הזיהוי. שמות בקבצים ובמפה עשויים להיות כינויים או שמות קודמים. עד לאישור היוצר אין לספור אותם כדמויות נפרדות.

|דמות|תפקיד ומיקום|ייצוג ומקור הזיהוי|
|---|---|---|
|פוטי (poti)|דמות לבחירה, אפשרות תגובה ייחודית בשני החדרים|3D בחצר וב־515, 2D במשחקונים. Scripts/character_select.gd|
|מטוס (matos)|דמות לבחירה, מזכיר גיטרה בתגובה אפשרית אצל מלי ותו|3D ו־2D באותם מרחבים. Scripts/character_select.gd, tali_room.json|
|ציקי (tziki)|דמות לבחירה, יכול לקרוא בשמו בשיחה עם מלי ותו|3D ו־2D באותם מרחבים. Scripts/character_select.gd, tali_room.json|
|שירן דאנס|גרה עם מאקו בדירתם המשותפת (ShiranRoom). מציעה ריזלה ומסיימת את השיחה לקראת משחק התפיסה|שיחה דו־ממדית, shiran_room.json|
|מאקו|גר עם שירן דאנס בדירתם המשותפת (ShiranRoom). פותח את המפגש ומגיב לקבלה או לסירוב|שיחה דו־ממדית, shiran_room.json|
|סאלי|גרה עם תו בדירתן המשותפת (TaliRoom). המפגש מוביל למשחק הכביסה basketball|הבהרת היוצר ותווית המפה sali|
|מלי (שם בדיאלוג)|פותחת ומסיימת את השיחה לפני משחק הכביסה|שיחה דו־ממדית, tali_room.json|
|תו|גרה עם סאלי בדירתן המשותפת (TaliRoom). פונה לשחקן ובאחד הענפים מבקשת להכניס בגדים לכביסה|שיחה דו־ממדית, tali_room.json|
|פודול הג׳יני|מפגש שאלות ותשובות בכניסה ליד הפנס|דיוקן podol.png בסצנה miriRoom.tscn והכיתוב במפה|
|מוטי|אב הבית, מוזכר בשיר הפתיחה|Assets/start/lyrics.json, שנייה 60. מפגש לא אומת|
|השומר|דופק בדלת לפי השיר. שמו הפרטי אינו ידוע|Assets/start/lyrics.json, שנייה 63.5. במפה יש עמדת שמירה|

שלוש הדמויות הראשיות יכולות גם להופיע כיריב המחשב במועדון כשאינן נבחרות (Scripts/battle_scene.gd). פרטי הבחירות והמודלים בסעיפים 11.3 ו־11.6. קובצי הדיאלוג נמצאים ב־Assets/rooms/dialogs.

#### שמות נוספים לבירור עם היוצר

|מקור|שמות או מזהים|מה טרם הוכרע|
|---|---|---|
|Scenes/menu/tab_map.tscn|מיא ולי, סאדו, אבי כזר, סתיו ואאורה|מי מהם דמויות, באילו מפגשים יופיעו ומה תפקידם|
|אותה מפה|״מבקש דברים״ (yogev), ״צריף אב הבית״ (loti)|האם המזהים הם שמות הדמויות ומה הקשר למוטי|
|ShiranRoom.tscn והמפה|בירן ומאקו במפה, miran.png ו־miki2.png בסצנה|מדוע מופיע השם בירן במפה ומי מוצג בכל תמונה|
|taliRoom.tscn והמפה|סאלי ותו במפה, tali.png ו־tav2.png בסצנה, מלי ותו בדיאלוג|האם טלי, מלי וסאלי הן אותה דמות|
|miriRoom.tscn ו־miri_room.json|מירי בשם הסצנה, פודול במפגש, טלי בין הדוברים בקובץ שלא חובר|האם מירי דמות נפרדת|
|Assets/characters|meirav.png, loti.png, miki1.png, tav.png|האם אלו דמויות נוספות או גרסאות גרפיות חלופיות|

### 4.2 התיעוד הראשוני מגרסה 0.1

העלילה המלאה לא שוחזרה. אין להמציא עלילה, שמות, תפקידים, יחסים או דיאלוגים במקום החומר הקיים.

| ישות | מידע מתועד | מידע להשלמה |
|---|---|---|
| דמות השחקן | קיימת דמות הנשלטת במרחב 3D | שם, זהות, מראה, מטרות, בקרות |
| שירן | מופיעה בתיעוד הקודם של חדרים/דמויות | תפקיד בעלילה, חדר, דיאלוגים, משימות |
| טלי | מופיעה בתיעוד הקודם של חדרים/דמויות | תפקיד בעלילה, חדר, דיאלוגים, משימות |
| מירי | מופיעה בתיעוד הקודם של חדרים/דמויות | תפקיד בעלילה, חדר, דיאלוגים, משימות |
| חדר 515 | מופיע בתיעוד הפרויקט | דמויות, מיקום, משמעות, משימות וחידות |

אין להסיק מהטבלה איזה אדם שייך לחדר 515, מי מופיע קודם, ומה היחסים בין הדמויות. אלו נושאים לחקירת הפרויקט.

### כרטיס אפיון לדמות (להשלמה לכל דמות)
- מזהה ושם; תפקיד בעלילה; קשרים לדמויות אחרות.
- מיקום ומצבים שבהם הדמות זמינה.
- מראה, מודל, שלד, פורטרט, קול ואנימציות.
- דיאלוגים, בחירות, תנאי הופעה והשלכות.
- משימות, חידות, פריטים ותלויות.
- מקורות בקוד/משאבים, סטטוס מימוש ושאלות פתוחות.

## 5. מערכות משחק

| מערכת | מה מתועד | המשך אפיון |
|---|---|---|
| דיאלוגים | קיימת מערכת מבוססת JSON | מבנה השדות, בחירות, הסתעפויות, טריגרים, תנאים, דיאלוגים חוזרים ושפות |
| חידות ומיני־משחקים | דווח על שני חדרים עם דיאלוגים ומיני־משחקים שהושלמו | שמות, חוקי משחק, בקרות, ניצחון/כישלון, רמזים, תגמולים, ניסיון חוזר |
| Inventory | קיימת תשתית מלאי/תפריט | סוגי פריטים, איסוף, שימוש, גריעה, תצוגה ותלות בעלילה |
| HUD | קיים HUD | רכיבים, ערכים, תצוגה ב-3D/2D, שינויים בזמן אמת |
| מצב משחק | קיים GameState וגם מעקב אחר חדרים | השדות, אירועים, מצבים, דגלים ונתוני התקדמות |
| מעבר סצנות | מעבר מהמתחם לחדרים וחזרה | שמירת מיקום, טעינת משאבים, אנימציית מעבר, אירועי כניסה ויציאה |
| שמירה וטעינה | תועד בעבר מימוש חסר של save_game() | לבדוק אם הושלם מאז; פורמט שמירה, טעינה, גרסה ושחזור התקדמות |
| GPT ו-TTS | הוזכרו בפרויקט הקודם | מטרה בפועל, קוד, ספק, ממשק, קולות, טיפול בכשלים, עלויות ופרטיות |

### עקרונות תשתית מוצעים
- מנגנון משותף למיני־משחקים: התחלה, סיום, ביטול, ניסיון חוזר ותוצאת האתגר.
- תשתית משותפת לדיאלוגים ומפגשים המופעלת על ידי נתונים.
- אירועים/Signals לעדכון HUD במקום תלות בעדכון בעת יצירת הסצנה בלבד.
- ניהול מצב מרכזי המאפשר לחדרים ולדיאלוגים לשלוח ולקרוא נתוני התקדמות.
- הפרדת תוכן ועלילה מהלוגיקה הטכנית לצורך הרחבה ועבודה עם סוכנים.

## 6. הגרפיקה, האנימציה והמשאבים

### 6.1 המצב הנוכחי לפי המשתמש (דצמבר 2026)

- הדמויות מוכנות חלקית.
- תנועת הדמויות נראית לא טבעית או מוזרה.
- המבנים אינם נראים טוב מספיק.
- העבודה על משאבי 3D מתבצעת בשילוב Blender.
- נדרש שיפור גרפי משמעותי, ונבחנת האפשרות לעבור מ-Godot ל-Unreal Engine.

אין כרגע בדיקה חזותית של הפרויקט או אבחון של הסיבה לבעיות האנימציה. יש להבחין בין איכות משאב המקור לבין אופן השימוש בו במנוע.

### 6.2 יעדי איכות מוצעים

**דמויות:** מראה עקבי, פרופורציות מתאימות לסגנון המשחק, מודלים ושלדים תקינים, פנים וביגוד בהתאם לעיצוב שקבע היוצר.

**אנימציה:** הליכה, ריצה, עמידה, התחלה ועצירה, סיבובים ומעברים טבעיים. בדיקה של rig, skin weights, retargeting, root motion, מהירות התנועה מול האנימציה, מגע הרגליים עם הקרקע והחלקת כפות רגליים.

**מבנים וסביבה:** שיפור פרופורציות וגאומטריה, קירות, חלונות, דלתות, פרטי חוץ, חומרים, טקסטורות, תאורה, צללים ועקביות סגנונית. יש לשמר את זהות המתחם ואת פריסתו כפי שתועדה בפרויקט או הוגדרה על ידי היוצר.

**חדרים 2D:** התאמת הרקעים, פורטרטים, ממשקים ומעברים לזהות הוויזואלית של העולם התלת־ממדי.

**אודיו:** למפות מוזיקה, סאונד סביבתי, דיבור ואפקטים קיימים, ולהגדיר מה חסר.

### 6.3 תהליך עבודה מוצע עם Blender וסוכנים
1. לזהות משאבי מקור וגרסאותיהם ולהכין רשימת משאבים.
2. לזהות ליקויים במודל, בשלד, בחומרים ובאנימציות ולשמור צילום/רינדור של המצב הקיים.
3. לבצע שינויים במשאבי Blender באמצעות כלים ואוטומציה מתאימים, תוך שמירה על המקור ללא דריסה.
4. לייצא בפורמט שהמנוע הנבחר תומך בו ולחבר את המשאבים לסצנה.
5. לבצע בדיקות חזותיות בזמן ריצה, כולל תנועה ומעברים.
6. לקבל אישור של היוצר על האיכות והסגנון לפני החלת שינויים בהיקף רחב.

יש לאמת זכויות שימוש והפצה של כל משאב ממקור חיצוני.

## 7. מצב טכני ידוע

המידע להלן התקבל מסיכום סקירת ZIP שנערכה ב-2.10.2026; הוא אינו סקירה עדכנית של הקוד.

- מנוע: Godot.
- GameState מוגדר כ-Autoload.
- מערכת דיאלוגים מבוססת JSON.
- HUD, Inventory, תפריט, מעקב חדרים ואינטראקציות.
- קיימות סצנות/דמויות הקשורות לחדר 515, שירן, טלי ומירי.
- הוזכרו שילוב GPT ו-TTS.
- באותה סקירה תוארה פונקציית save_game() ריקה ו-HUD שקרא את המצב ב-_ready() בלבד. יש לאמת את המצב בפועל לפני פתיחת משימות תיקון.

אין מידע מאומת על גרסת Godot, עץ התיקיות, שמות סקריפטים נוספים, גרסאות Blender או מימוש עדכני.

## 8. בחינת מעבר ל-Unreal Engine

**לא התקבלה החלטה סופית להחליף מנוע.** השיקול העיקרי הוא איכות הדמויות, האנימציה והסביבה, בשילוב יכולת הסוכנים לבצע את רוב העבודה באופן עצמאי. התשתית הלוגית הקיימת אינה מגבלה מוחלטת מבחינת היוצר.

### POC מוצע
להשוות את אותה סצנת בדיקה בשני המנועים:
- מבנה אחד מהמעונות וסביבתו הקרובה.
- דמות קיימת אחת.
- הליכה, ריצה, סיבוב, עצירה ותאורה.
- אינטראקציה עם דלת וטעינת חדר 2D עם דיאלוג לדוגמה, תוך שימוש בתוכן קיים אם אפשר.

מדדים: איכות ויזואלית, תנועה, זמן עבודה, כמות העבודה הידנית, יכולת הסוכן לשנות ולבדוק, תאימות Blender ומשאבים, ביצועי משחק על חומרת היעד, קלות המימוש של 2D ומצב המשחק. יש להשוות גם שיפור של הפרויקט הקיים ולא רק ברירות מחדל של המנועים.

ב-Unreal יש לבחון שימוש במערכות אנימציה מוכנות כגון IK Retargeting ו-Game Animation Sample ובמערכות תאורה מודרניות. אין להתחייב לשימוש ב-MetaHuman, לריאליזם מלא או לשכתוב התוכן לפני החלטה של היוצר.

### אם יוחלט על מעבר
- לשמר תוכן, דיאלוגים, חוקי חידות ומשאבי מקור.
- למפות את מערכות Godot והמקבילות האפשריות ב-Unreal, כולל UI דו־ממדי וזרימת הסצנות.
- להפריד שכבה לוגית ונתונים ככל האפשר ממימוש תלוי מנוע.
- לבצע מעבר הדרגתי ולוודא התאמה פונקציונלית לפני מחיקת או נטישת רכיבים קיימים.

## 9. שיטת עבודה עם סוכני AI

היוצר מספק החלטות עלילה, עיצוב, משאבים וקריטריונים חזותיים. הסוכנים אחראים לחקירת קוד, מימוש, שילוב משאבים, בניית סצנות, בדיקות ותיעוד.

**מוצע:** חלוקת אחריות לפרקי עבודה: חקירה ואפיון, פיתוח מערכות משחק, Blender/משאבי 3D, גרפיקה ואנימציה, QA. ניתן לבצע את התפקידים גם באמצעות סוכן אחד; אין חובה להקים מערך רב־סוכנים.

כל שינוי נרחב צריך להיות ניתן לבדיקה ולחזרה לאחור. החלטות עלילה, שינוי עיצוב ומעבר מנוע נשארות באישור היוצר.

---

## 10. הנחיות לקודקס — השלמת האפיון מתוך הפרויקט

**המשימה הנוכחית היא חקירה ותיעוד בלבד, לא פיתוח, שיפור גרפיקה או המרה ל-Unreal.**

1. קרא את המסמך ואת הוראות הפרויקט (AGENTS.md, README והנחיות מקומיות, אם קיימות).
2. סרוק את הפרויקט הקיים: project.godot, סצנות, GDScript/C# במידת הצורך, משאבים, JSON, הגדרות, shaders, מודלים, קבצי Blender, תמונות, אודיו, קבצי תיעוד ותיקיות רלוונטיות. אל תשנה את קבצי המימוש. אל תעתיק מפתחות API או סודות למסמך.
3. חפש מסמכי אפיון מקוריים, הערות, TODO וקבצי עלילה. אם נמצא מסמך מקורי, ציין את נתיבו והשווה את תוכנו לאפיון זה.
4. חלץ את כל המידע על העלילה, הדמויות, החדרים, המפה, מטרות השחקן, הדיאלוגים, הבחירות והחידות, כולל סדר ותלויות אם אפשר להסיק אותם מהקוד.
5. תעד כל סצנה/חדר:
   - מזהה, שם ונתיב.
   - תנאי כניסה, יציאה, דמויות, אובייקטים, פעולות, חוקי חידות.
   - קבצי דיאלוג, עדכוני מצב, פריטים, תלויות בחדרים אחרים.
   - סטטוס מימוש (מומש / חלקי / לא ממומש / לא ידוע).
6. תעד כל מערכת משותפת בעזרת נתיבים ושמות מחלקות/פונקציות. בנה תרשים של מעברי הסצנות ושל התלות בין רכיבי המשחק.
7. הפק רשימת משאבי גרפיקה: מקור, נתיב, פורמט, שימוש, מודל/שלד/אנימציות/חומרים, מצב איכות ככל שניתן לבדוק. הפרד בין בעיה שנצפתה לבין חשד הדורש בדיקה חזותית.
8. בדוק האם הקוד תואם את התיעוד הישן, כולל save_game(), עדכוני HUD ושני החדרים שתוארו כמושלמים. אם המידע השתנה, עדכן לפי הקוד וציין את מקור העדכון.
9. השלם את המסמך הזה לפי הממצאים. לכל עובדה מהותית צרף מקור בפרויקט, רצוי נתיב וסמל בקוד או שורות. שמור על הבחנה בין:
   - כוונת היוצר המתועדת.
   - התנהגות שמומשה בקוד.
   - התנהגות שהוכחה בהרצה.
   - הצעה עתידית.
   - מידע חסר.
10. אם מידע חסר או קיימת סתירה, אל תמציא. צור רשימת שאלות פתוחות ממוקדת ליוצר.
11. אל תבצע המרה ל-Unreal ואל תשנה מנגנוני משחק או משאבים במסגרת משימה זו. אם נדרשת הרצה לצורך אימות, השתמש בסביבה הקיימת, אל תתקין תלות חדשה ללא אישור, ואל תפעיל שירותים חיצוניים הכרוכים בעלות או חשיפת מידע ללא אישור.

### תוצרי החקירה המבוקשים
- האפיון המעודכן והמלא בקובץ Markdown זה (או עותק חדש אם הקובץ המקורי צריך להישמר).
- מפת חדרים וסצנות, לרבות תרשים Mermaid במידת האפשר.
- רשימת דמויות, דיאלוגים ומיני־משחקים.
- רשימת משאבי גרפיקה ואנימציה ומצבם.
- פערים בין האפיון לבין המימוש בפועל, עם ראיות והמלצות לבדיקות.
- שאלות פתוחות ליוצר ומידע הנדרש להכרעה בין המנועים.

### קריטריון סיום
המסמך צריך לאפשר לסוכן חדש להבין את המשחק, העלילה והמערכות הקיימות ללא הסתמכות על השיחות הישנות, ולשמש בסיס להמשך פיתוח או הגדרת POC למעבר מנוע. אם אין מספיק ראיות להשלמת חלק מסוים, סמן זאת במפורש.


## 11. ממצאי החקירה מ־17.12.2026

**מעמד המסמך.** פרקים 1–10 מבוססים על גרסה 0.1, כולל כוונת היוצר, השאלות המקוריות והצעות עתידיות. פרק זה מעדכן אותם בכל הנוגע למימוש. הנספחים מכילים תמלילים, אינדקס סצנות, מיקומים, סמלי קוד ומלאי קבצים. ״מומש״ פירושו שנמצאו קוד וחיבור בסצנה. ״חלקי״ מציין גבול מזוהה במימוש. אין כאן תוצאות הרצה. לא הופעלו המנוע, הסרט או שירותי הרשת.

נבדק עץ הקבצים ב־D:\projects\godot\withchetgpt, כולל addons ומעטפת הפרויקט, ללא מטמון הייבוא .godot כמקור לתוכן. לא אותרו AGENTS.md, README, מסמך אפיון נוסף או קובץ עלילה נפרד. אין מאגר Git מזוהה בתיקייה לבדיקת גרסאות קודמות. קובץ הטקסט License.txt בחבילת KayKit_Furniture_Bits_1.0_FREE הוא מסמך רישיון. לא נמצא TODO שמגדיר המשך עלילתי. אין בכך קביעה לגבי גיבויים מחוץ לפרויקט.

### ייצוג הדמויות לפי המרחב — הבהרת היוצר

לכל אחת משלוש הדמויות הראשיות — פוטי, מטוס וציקי — יש גם מודל תלת־ממדי וגם ייצוג דו־ממדי. הבחירה קובעת את זהות הדמות לאורך המשחק. אופן הצגתה משתנה לפי המרחב והפעילות.

|מרחב|סביבת המשחק|ייצוג הדמות והפעילות|
|---|---|---|
|חצר המעונות|תלת־ממד|תנועה וחקירה עם המודל התלת־ממדי של הדמות שנבחרה|
|חדר 515|תלת־ממד|גם בתוך הדירה ממשיכים לנוע עם הדמות התלת־ממדית|
|שאר החדרים|בדרך כלל דו־ממד|שיחות ומשחקונים דו־ממדיים. בשיחה אפשר לזהות את השחקן לפי שמו ובחירותיו, ובמשחקונים לפי הגרפיקה של הדמות שנבחרה|

ההבחנה בין המרחבים היא חלק מכוונת היוצר. חדר 515 הוא חריג מפורש לכלל החדרים הדו־ממדיים בפרק 2.2 ובתרשים פרק 3. אין להסיק שכל דמות משנה קיימת בשני הפורמטים או שבכל שיחה מוצגת דמות השחקן בגוף מלא. מקורות המימוש מפורטים בסעיפים 11.3–11.6.

### 11.1 מה השחקן יודע

במסך הפתיחה כתוב **״עמק ישמעאל והבוף שנעלם״** (Scenes/start.tscn, שדה text). בגרסה המשוחזרת כתוב ״הבוף הנעלם״. שם הפרויקט הטכני הוא withChetGPT. אין הכרעה בשם ההפצה. project.godot מצהיר על תאימות 4.6 ו־Forward Plus. ב־export_presets.cfg מוגדר Windows Desktop. גרסת העורך המותקנת ויעדי הפצה נוספים לא אומתו.

שיר הפתיחה ״ניצוצות של קליפר זר״ מציג צמד, מספר 515, אובדן בוף ושכחה היכן הוא, דירה מעושנת, מזגן מטפטף, מוטי אב הבית ושומר בדלת (Assets/start/lyrics.json, שניות 15–68). ההומור והסלנג בעברית ניכרים גם בבחירות. אין זיהוי ודאי של הצמד עם שתיים משלוש הדמויות. אין ראיה שמוטי או השומר נותנים משימה. אין תמלול מאומת של הסרט. לא נמצא משתנה לבוף, מנגנון חיפוש או סיום עלילתי. אין בסיס לזהות את הבוף עם פריט הריזלה. מטרות מדידות נמצאו בתפיסה, בכביסה ובקרב. אין סדר מחייב בין הכניסות או בדיקת השלמת חדר כתנאי לכניסה הבאה.

### 11.2 מסלול ומפת תלות

~~~mermaid
flowchart TD
  S[start] -->|Next| V[introMovie]
  V -->|finished / ui_cancel| C[character_selection2]
  C -->|Start| M[main]
  M -->|miran| A[ShiranRoom]
  M -->|515| B[Room515]
  M -->|bas| L[basketball]
  M -->|tali| T[taliRoom]
  M -->|club| F[battle_scene]
  M -->|lamp| P[miriRoom]
  A -->|end| G[catch_game]
  T -->|end| L
  B -->|ExitArea| M
  P -->|Exit| M
  G -->|ExitButton| M
  L -->|ExitButton| M
  C -.-> GS[GameState]
  GS -.-> Player
  GS -.-> HUD
  GS -.-> Map
  A & T --> D[dialogue_manager]
  D -.-> GS
  G & L -.-> GS
  P -.-> HTTP[GPT / TTS]
~~~

חצים רציפים מייצגים מעברים או הפעלת מנהל הדיאלוג. מקווקווים מציינים מעבר נתונים. הקרב נשאר ללא חץ חזרה. תרשים פרק 3 מתאר את החזון.

1. ה־UID ב־project.godot תואם ל־Scenes/start.tscn. הקוד Scenes/startScene.gd מציג מילים לפי זמן הנגן. כפתור ההמשך מפעיל את Scenes/introMovie.tscn עם Assets/video/intro2.ogg בניגון אוטומטי. Scenes/video_stream_player.gd מטפל בסיום ובדילוג.
2. Scenes/character_selection2.tscn עם Scripts/character_select.gd מפעילה בחירה אחת בכל פעם. _select_character משנה תצוגה ומפעילה צליל, שומרת שם עברי, מזהה אנגלי, הפניה לכפתור ונתיב דיוקן ומאפשרת התחלה. _on_start_pressed טוענת את Scenes/main.tscn. אין להסתמך על חיי הכפתור אחרי החלפת הסצנה. לא נמצאה כניסה שוות ערך אל character_selection.tscn שבשורש.
3. ב־main נקודת Player היא ‎(-1.134, 0.25, 0)‎. נכללים כביש, מכוניות, דשא, גבולות, שמירה, מחסן גנרטור, תאורת סביבה ומבנים. ב־buildings.tscn יש 12 מופעים בשמות המתחילים ב־building_B_withoutBase. ספירה זו אינה מספר הדירות הנגישות. מיקומי הצמתים בנספח ב. הגבולות הפיזיים ועבירות השבילים לא נבדקו במשחק.
4. Scenes/BuildingEntry.tscn עם Scenes/buildingEntry.gd מחברת כניסה ויציאה מ־EntryArea. גוף בשם Player מציג תווית ומאפשר E ‏(interact) לטעינת PackedScene. בדיקת הקבוצה player משמשת להדפסה. המערכת שבתיקיית interaction אינה הקוד המבצע את ששת המעברים. חזרה ל־main טוענת סצנה מחדש. לא נמצא שחזור מיקום ליד הדלת.

|הורה ב־Scenes/main.tscn|X,Z מקומיים בקירוב|יעד ביחס ל־Scenes/rooms/|תפקיד ומצב|
|---|---|---|---|
|buildings/miran|−0.34, −6.54|ShiranRoom.tscn|דירת שירן דאנס ומאקו (במפה ״בירן ומאקו״), שיחה ותפיסה, חלקי|
|buildings/515|1.22, −6.58|Room515.tscn|״דירת הזוהמה״, סיור תלת־ממדי, חלקי|
|buildings/bas|2.81, −6.58|games/basketball/basketball.tscn|״נסיון כדורסל״, מעקף ישיר של השיחה, מומש|
|buildings/tali|0.80, −4.56|taliRoom.tscn|דירת סאלי ותו, שיחה וכביסה, חלקי|
|buildings/club|−2.11, 8.08|games/fight/battle_scene.tscn|מועדון המעונות, קרב חלקי|
|lamp|−5.75, −11.24|miriRoom.tscn|פודול, ממשק שיחה מקוונת חלקי|

### 11.3 דמויות ומפגשים

לכל דמות שחקן אותו בקר. המזהה קובע את Scenes/characters/{id}_ready.tscn, דיוקן Assets/hud/{id}.png, שלושת מצבי הכפתור ב־Assets/Character_selection, צליל Assets/Sounds/{id}_sound.wav וגרפיקת המשחקונים ב־Assets/characters/mini-game. המקורות הם character_select.gd, הבקר שבסעיף 11.5 וקוד המשחקונים. לא נמצאו נתוני עבר או יתרונות משחקיים ייחודיים.

|דמות|מזהה|בחירה ייחודית בשירן|בחירה ייחודית בדירת סאלי ותו|
|---|---|---|---|
|פוטי|poti|התלהבות מריזלה, קבלה|משחק מילים, מסלול הצעה|
|מטוס|matos|שאלה מהי ריזלה, סירוב|שכח את הגיטרה, מסלול הצעה|
|ציקי|tziki|הבחירות הכלליות בלבד|קריאה בשמו, מסלול סירוב|

**הדירה של שירן דאנס ומאקו (ShiranRoom).** לפי היוצר, שירן דאנס ומאקו גרים יחד בדירה זו. הסצנה Scenes/rooms/ShiranRoom.tscn מובילה בתום השיחה למשחק התפיסה Scenes/rooms/games/catch/catch_game.tscn. Scenes/rooms/shiran_room.gd מסמנת biran ומתחילה ב־start של shiran_room.json. הרקע shiran-dance-room.jpg. מאקו מקבל את השחקן ושירן דאנס מציעה ריזלה בחדרו. כולם יכולים להודות או לסרב. מאקו מגיב לפי הבחירה. שירן מסיימת ושני הענפים מובילים לתפיסה. אין הוכחה שבירן ושירן הן אותה דמות.

**הדירה של סאלי ותו (TaliRoom).** היוצר אישר שסאלי ותו גרות יחד. הסצנה Scenes/rooms/taliRoom.tscn מובילה למשחק קליעת הכביסה לסל ב־Scenes/rooms/games/basketball/basketball.tscn. Scenes/rooms/tali_room.gd מסמנת sali וטוענת tali_room.json מעל tali.jpg. מלי ותו מדברות עם השחקן. התגובה הכללית מובילה לבקשה של תו להכניס בגדים לכביסה. בענף האחר מלי מתקנת את המשפט. שני המסלולים עוברים לכביסה, גם בלי שהבקשה נשמעה. שם הדיירת המאושר הוא סאלי. עדיין לא ידוע אם ״מלי״ בדיאלוג ו־tali בשם הקובץ מתייחסים אליה.

**שני החדרים שדווחו כגמורים.** אלה שני חיבורי JSON למשחקון שנמצאו. הזיהוי עם הדיווח הקודם סביר אך לא מוכח. Scripts/dialogue_manager.gd מחליפה {player_name}, מקדמת ב־ui_accept ומציגה כפתורים לפי requires_character ו־requires_item. בכל כניסה השיחה מתחילה מחדש. ב־proceed_dialog הקדימות היא choices, אחריו next ואז action. בשני קובצי הנתונים offer_rizzla מגדיר type ו־item ברמה העליונה לצד next. הקוד עובר ל־end בלי להפעיל handle_action על give_item. גם סינון הצעה שכבר התקבלה מחפש action מקונן. לפיכך אין כאן הוספת rizzla למלאי, אף שמאקו אומר שהפריט בפאוץ׳. ב־end הפעולה מקוננת כנדרש. נספח א מציג את כל הבחירות.

**515.** Scripts/room_515.gd מסמנת 515. בסצנה עצמה יש Player, ממשק, מיטה, שולחנות, כיסאות, מדף, תמונות ודלת. לא נמצאו דיאלוג או איסוף מחפצי החדר. Scripts/515in-door.gd מחזירה ב־E ל־main. נמצא חיבור body_entered ב־ExitArea אך לא חיבור מקביל ל־body_exited. יש לבדוק אם ניתן לצאת גם אחרי התרחקות.

**מירי ופודול.** בסצנה miriRoom מופיעים פודול, Assets/characters/podol.png ורקע Assets/single/bg.jpg. Scripts/dialogue_managerGPT.gd מסמנת podol כבר בכניסה, מציגה שער סיסמה, מאפשרת הזנת שאלה ושולחת שאלה ושם שחקן לשירות emek-talk.php. התשובה מפוענחת מ־choices ומועברת ל־emek-voice.php להשמעת MP3. יש טיפול חלקי בשגיאות פענוח ובכשל TTS. save_to_history מנהלת מערך מקומי עם ניסיון להגביל לשש רשומות. אין חיבור מוכח ללשונית ההיסטוריה. כפתור ChatbotButton מחובר גם להודעת אפשרות עתידית בקוד וגם לחזרה למתחם בסצנה. סדר התוצאה דורש בדיקה. לא אומתו שירות, ספק, מודל, קול, מחיר, מדיניות שמירה או תוכן תשובות. הקובץ miri_room.json כולל פודול, תו, טלי, מאקו ושירן דאנס, אך לא נמצא חיבורו למפגש. יעד הסיום בו חסר את תיקיית catch שבנתיב הקיים.

### 11.4 חוקי המשחקונים

[מסמך המיני־משחקים — משימות פתוחות ובדיקות קבלה](mini-games.md)

**תפיסה · catch-game.** ב־catch_game.gd הפונקציה reset_game מאפסת ל־60 שניות ואפס נקודות. SpawnTimer בסצנה games/catch/catch_game.tscn מוגדר ל־1.5 שניות. בכל אירוע נבחר אחד מבין pin1, bang, ashtray, bottle, rizla במיקום אופקי אקראי. catch_game_items.gd מוריד אותו ב־150 יחידות לשנייה עם מלבן לפי ממדי התמונה. פגיעה בקבוצת Player מוסיפה נקודה, Ground גורעת אחת עד רצפה של אפס. catch-game-player.gd מאפשר שמאלה וימינה במהירות בסיס 400 וקפיצה ב־ui_accept מהקרקע. בסיום טבעי end_game שומרת תוצאה, 20 ומעלה מזכות בניצחון. force_game_over בביטול מציגה הפסד בלי שמירת תוצאה. אפשר לאפס או לחזור למתחם. אין העברת פריטי התפיסה למלאי.

**כביסה · basketball.** Scripts/basketball.gd מתחילה עם 30 זריקות. Scripts/thrower.gd מספקת נקודת זריקה ואנימציה. Scripts/cloth_ball.gd בוחרת חולצה או תחתונים. מכוונים בעכבר, מחזיקים ui_accept לטעינה מאפס בקצב 800 עד 3000 ומשחררים להפעלת כבידה ומהירות בכיוון הסמן. מוצגים קו ומד כוח. Scripts/laundry_basket.gd מזהה cloth_ball, משדרת basket_scored ומסירה את הבגד. כל קליעה שווה נקודה, 10 מספיקות לניצחון. ניסיון חוזר טוען את הסצנה מחדש. כפתור היציאה מחזיר למתחם, בעוד ui_cancel קורא ל־quit. בשחרור האחרון התוצאה מוצגת לפני נחיתת הבגד. קליעה מאוחרת עשויה לשנות את הנתון השמור בלי לרענן את הודעת הסיום. יש לבדוק גם יצירה כפולה של בגד כי גם שחרור וגם קליעה מתזמנים spawn_cloth.

**קרב · battle_scene.** Scripts/battle_scene.gd בוחרת יריב ממוחשב אקראי משתי הדמויות הנותרות. אחרי שתי המתנות של שלוש שניות נפתחת התנועה. Scripts/Fighter.gd מגדירה A/D לתנועה, W לבעיטה בקפיצה עם כיוון אופציונלי ורווח להתקפה. check_hit בודקת חפיפת אזורים. פגיעה גורעת 10 מתוך 100, ב־10 ומטה מופעל צליל סיום ובאפס die. האלגוריתם handle_ai מתייחס למרחק ולבריאות. Scripts/fight_player_hud.gd משמש לפסי החיים. לא נמצאו רישום ניצחון ב־GameState, סבב נוסף, ניסיון חוזר או מעבר חזרה בסיום הקרב.

### 11.5 תנועה, ממשק והמשכיות

- **שחקן.** Scenes/Player.tscn הוא CharacterBody3D עם Collider, מצלמה תחת Head ו־CharacterSpawn. הקוד הפעיל הוא addons/proto_controller/proto_controller_wow.gd. ב־_physics_process קדימה ואחורה ב־W/S או חצים, A/D או חצים לסיבוב, מהירות בסיס 7, קפיצה ב־ui_accept בכפוף לתנאים. גרירת עכבר ימנית מסובבת גוף ומבט, שמאלית מזיזה מבט עם חזרה. O מחליף מצב ריקוד. קובצי ניסוי בשורש אינם הבקר המחובר כאן.
- **מצב.** Scripts/GameState.gd הוא Autoload לפי project.godot. inventory הוא מערך מחרוזות, add_item מונעת כפילות ו־has_item בודקת חברות. לא נמצאו פעולה לגריעה או צריכה, או קידום puzzles_completed. rooms_visited הוא מילון ביקורים. אין בו מעקב השלמה. שני המשחקונים כותבים mini_games_results לפי מזהה אנגלי ואז שם משחק, עם score ו־completed. תוצאה חדשה מחליפה את הקודמת, גם אחרי הצלחה.
- **HUD.** Scripts/ui_overlay.gd קוראת ב־_ready בלבד דיוקן, שם וספירת הצלחות מתוך 15. הפונקציה count_completed_games משתמשת ב־selected_name העברי במקום selected_name_eng שבו השתמשו הכותבים. גם יצירה מחדש של ה־HUD אינה פותרת את אי־ההתאמה. המספר 15 הוא טקסט תצוגה, אין רשימת 15 אתגרים מאומתת.
- **תפריט.** בבקר, Tab או Esc במתחם שומרים מיקום בפתיחה ומציגים מפה או מסתירים תפריט פתוח. Scripts/overlay_menu.gd מחליפה לשוניות. בשלוש הסצנות tab_inventory, tab_hidden_map, tab_dialog_history תחת Scenes/menu נמצא כיתוב בלבד. Scripts/tab_map.gd ממירה X,Z בין ‎(−6.15,−11.68)‎ ל־‎(4.57,10.45)‎ למפה 1400×699 בהחלפת צירים והיפוך X. אלו גבולות חישוב. הסמן מתעדכן לפי המיקום האחרון, התוויות נטענות בכניסה לפי קיום המפתח. רק ארבע כתיבות ביקור אותרו. אין להסיק משאר התוויות שהחדרים פעילים.
- **שמירה ויציאה.** התיאור מאוקטובר עדיין תקף. save_game ב־Scripts/GameState.gd מכילה pass בלבד. _on_save_pressed מדפיסה הצלחה בכל זאת. אין מסלול טעינה מזוהה. exit ממופה ל־Esc וקוראת ל־quit ב־_unhandled_input. קיימים גם מטפלים מקומיים ב־Esc וב־ui_cancel. יש לבדוק סדר טיפול בכל מסך לפני קביעה מה יקרה בפועל.

### 11.6 גרפיקה, שלדים וצליל

המקור הישיר של המבנים הוא Assets/KayKit/gltf/building_B_withoutBase.gltf לפי buildings.tscn. ב־515 משולבים בין השאר דגמי Furniture Bits ו־Prototype Bits מחבילת KayKit_Bits_Bundle1_1.0. אין קובץ blend בעץ שנסרק. לא ידועים קובצי המקור מחוץ לפרויקט, גרסת Blender או זכויות כל נכס. אין להסיק מרישיון תיקייה אחת על המאגר כולו.

ב־Assets/characters/animation/{id}/{id}-ready.glb לכל דמות רשת אחת, skin אחד וחומר אחד. למטוס ולציקי dance ו־run. לפוטי גם Armature, jump ו־walk. המידע מתוך מערכי הקבצים עצמם. הבקר מפעיל run קדימה ואחורה במהירות ניגון חיובית או שלילית, dance, ועצירה עם seek לאפס. play_anim משנה מהירות רק בהחלפת שם קליפ. שינוי כיוון רצוף על אותו קליפ הוא מקרה לבדיקה. לא הוכח שהבדלים אלה גורמים לתנועה החריגה שעליה דיווח היוצר. לא בוצעה הערכה חזותית של התאמת שלדים, מגע בקרקע, תאורה או איכות המבנים.

לקרב שלושה גיליונות fighter_ בגודל 1000×1855, חיתוך 333×371 לפי load_sprite_frames למצבי idle, run, kick, jump_kick, death. לכביסה גיליונות trow ולתפיסה זוגות תמונות תנועה וקפיצה. הפתיחה משתמשת ב־Assets/start/start.jpg וב־kliper-zar.wav. צלילי בחירה, תפיסה וקרב מפורטים בנספח ג לפי הנתיבים. קול פודול מבוקש בזמן השיחה. ללא בדיקת שמע אין הערכה של איכות או סנכרון.

### 11.7 בדיקות מוצעות לפני החלטות פיתוח

|בדיקה|מה לתעד|
|---|---|
|מסלול מלא לכל דמות מהפתיחה, כולל דילוג|טעינת מודל, דיוקן, שמע, אפשרויות בלעדיות והבדל בין Esc לסיום רגיל|
|כניסה לכל ששת הטריגרים, התרחקות מהדלת ב־515 וחזרה|תוויות, טווח אינטראקציה, מיקום חזרה וביקור חוזר במפה|
|קבלה וסירוב בשתי השיחות|ערך inventory לפני ואחרי offer_rizzla והפעלת המשחקון מכל ענף|
|תפיסה ב־19 וב־20, כביסה ב־9 וב־10 כולל קליעה אחרונה|מסך תוצאה מול המילון וה־HUD, ביטול, ניסיון חוזר והפסד אחרי ניצחון|
|ניצחון והפסד בקרב, שמירה והפעלה מחדש|אפשרות לצאת מהקרב והאם נשמר מידע בפועל|
|מפגש פודול עם תשובות מדומות תחילה|סיסמה שגויה, ניתוק, תשובה לא תקינה, כשל קול, היסטוריה וכפתור יציאה|
|אותו מסלול חוץ עם כל דמות|צילום עמידה, היפוך כיוון, קפיצה, ריקוד, החלקת רגליים, חיתוך מצלמה וזמן פריים|

### 11.8 שאלות ליוצר

1. מהו שם ההפצה, מה בדיוק אבד, מי מחפש אותו ואיזה אירוע מסיים את הסיפור? האם 515 היא נקודת מוצא עלילתית?
2. מה הקשר בין בירן לשירן, סאלי למלי ולטלי, ומירי לפודול? מי הצמד בשיר ומה תפקידם של מוטי והשומר?
3. האם ריזלה אמורה להתקבל גם בשיחת הכביסה, היכן משתמשים בה, והאם הכניסה הישירה לכביסה מיועדת להישאר?
4. מה מייצג היעד 15, מה תפקיד הקרב ומה נשמר בין ניסיונות ובין הפעלות?
5. מהו חומר המקור הזמין לדמויות ולבניינים, ומהן הרשאות ההפצה והעיבוד? מי קהל היעד ומהן השפות והפלטפורמות הנדרשות?
6. מה נדרש משירות השיחה מבחינת קול, פרטיות, תקציב וזמינות ללא רשת?
7. לצורך ההשוואה בפרק 8, מהי חומרת היעד, רזולוציית הבדיקה, קצב הפריימים הרצוי, רף איכות התנועה וזמן העבודה המותר? אין מדידות השוואתיות שעל בסיסן ניתן לבחור מנוע בשלב זה.



## נספח א — תמליל ונתיבי בחירה

הכתיב במקור נשמר. השדות בשורה הם נתוני הקובץ גם כשמנהל הדיאלוג אינו מבצע אותם.
### Assets/rooms/dialogs/miri_room.json

|צומת|דובר או תנאי|נוסח|הבא|פעולה או דרישה|
|---|---|---|---|---|
|start|פודול|מה קורה יסטלן בלי מעצורים ?|hello2| |
|hello2|תו|{player_name} מה אתה עושה פה|hello3| |
|hello3|טלי|בחודשי היין כמו קבב...|| |
|↳ hello3|פוטי|את מתכוונת בחודשי ה*ין כמו חרמן ?|offer_rizzla||
|↳ hello3|כולם|מה קורה בנות ?|offer_rizzla||
|↳ hello3|מטוס|שיט שכחתי את הגיטרה|no_rizzla||
|↳ hello3|ציקי|ציקקקקיייי ציקקקייי ציקקייייייי|no_rizzla||
|offer_rizzla|מאקו|קיבלת גבר, שמתי לך בפאוץ גבררררר|end|give_item rizzla|
|no_rizzla|מאקו|סאחייי בלאטטההההה, אבל כנס למאקוווווו|end| |
|end|שירן דאנס|יאללה עוף עוף לפני שאני אתן לך אחת||{'type': 'change_scene', 'scene': 'res://Scenes/rooms/games/catch_game.tscn'}|

### Assets/rooms/dialogs/shiran_room.json

|צומת|דובר או תנאי|נוסח|הבא|פעולה או דרישה|
|---|---|---|---|---|
|start|מאקו|כנס למאקוווו תתעדכן אהההה קורה|hello2| |
|hello2|שירן דאנס|{player_name} מה המצב|hello3| |
|hello3|שירן דאנס|אם אתה רוצה ריזלה יש בחדר של מאקו תרגיש חופשי|| |
|↳ hello3|פוטי|ריזלללה ללההההה לההההה לההההה|offer_rizzla||
|↳ hello3|כולם|בטח תודה|offer_rizzla||
|↳ hello3|כולם|לא באתי בשביל זה|no_rizzla||
|↳ hello3|מטוס|מה זה ריזאלה ?|no_rizzla||
|offer_rizzla|מאקו|קיבלת גבר, שמתי לך בפאוץ גבררררר|end|give_item rizzla|
|no_rizzla|מאקו|סאחייי בלאטטההההה, אבל כנס למאקוווווו|end| |
|end|שירן דאנס|יאללה עוף עוף לפני שאני אתן לך אחת||{'type': 'change_scene', 'scene': 'res://Scenes/rooms/games/catch/catch_game.tscn'}|

### Assets/rooms/dialogs/tali_room.json

|צומת|דובר או תנאי|נוסח|הבא|פעולה או דרישה|
|---|---|---|---|---|
|start|מלי|אדם צובר זכרונות כמו אשכים...|hello2| |
|hello2|תו|{player_name} מה אתה עושה פה|hello3| |
|hello3|מלי|בחודשי היין כמו קבב...|| |
|↳ hello3|פוטי|את מתכוונת בחודשי ה*ין כמו חרמן ?|offer_rizzla||
|↳ hello3|כולם|מה קורה בנות ?|offer_rizzla||
|↳ hello3|מטוס|שיט שכחתי את הגיטרה|offer_rizzla||
|↳ hello3|ציקי|ציקקקקיייי ציקקקייי ציקקייייייי|no_rizzla||
|offer_rizzla|תו|אם אתה פה אולי תשים את הבגדים בכביסה ?|end|give_item rizzla|
|no_rizzla|מלי|אמרתי בחודשיייי הקיץץץץץ כמו חלב|end| |
|end|מלי|צא לעבוד בחור צעיר אולי יהיה לך אשך זעיר||{'type': 'change_scene', 'scene': 'res://Scenes/rooms/games/basketball/basketball.tscn'}|

### Assets/start/lyrics.json — שיר הפתיחה

|שנייה|שורה|
|---|---|
|1.0|שיר הנושא: ניצוצות של קליפר זר|
|15.0|כן אנחנו שניים הסטלן והמלא|
|19.0|אני זה המסטול שרואה עולם אחר|
|23.5|תקעת נוד שונה וזה הולך וממלא|
|27.5|חמש אחד חמש זה מספר טיפה שונה |
|32.0|זה כמו מכת סטלן שנעלם לו כבר הבוף|
|35.5|הוא לא זוכר לאן, ואז נכנס הוא לטירוף|
|39.5|ניצוצות של קליפר זר, פוף אחד של מאושר|
|44.0|מתחיל ואז נגמר, למי אכפת בכלל שכבר בחוץ מחר|
|55.5|מזגן שמטפטף מעל ומרטיב את הריצפה|
|60.0|מוטי הוא אב הבית, חופר ולא נרגע|
|63.5|מי זה דופק בדלת? זה שומר קצת משוגע|
|68.0|אולי דירה מסרוחה אבל עשן מסתיר אותה|
|72.0|זה כמו מכת סטלן שנעלם לו כבר הבוף|
|76.0|הוא לא זוכר לאן, ואז נכנס הוא לטירוף|
|80.0|ניצוצות של קליפר זר, פוף אחד של מאושר|
|84.0|מתחיל ואז נגמר, למי אכפת בכלל שכבר בחוץ מחר|

## נספח ב — אינדקס סצנות ומערכות

המזהה הוא הנתיב ביחס ל־res://. הפניות הן הצהרות משאב או מחרוזות נתיב ישירות. טעינה לפי שם דמות מפורטת בגוף המסמך. לסצנת רכיב אין מעבר עצמאי ידוע אלא אם צוין בפרק 11.

|סצנה|הפניות ממקור|קוד מוצהר|מספר צמתים ודוגמאות|מצב סטטי|
|---|---|---|---|---|
|addons/proto_controller/proto_controller.tscn|אין הפניה ישירה|addons/proto_controller/proto_controller_wow.gd|5 · ProtoController, Mesh, Collider, Head, Camera3D|שילוב לא ידוע|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemanet.tscn|אין הפניה ישירה|—|2 · Basemanet, basemodule_C2|שילוב לא ידוע|
|barrier_6m.tscn|borders.tscn|—|10 · Barrier_6M, Post, Beam, Safety stickers, Beam plugs, Shaft, Cylinder, MeshInstance3D, StaticBody3D, CollisionShape3D|רכיב קיים|
|basemodule_c_2.tscn|אין הפניה ישירה|—|4 · basemodule_C2, MeshInstance3D, StaticBody3D, CollisionShape3D|שילוב לא ידוע|
|borders.tscn|Scenes/main.tscn|—|60 · borders, fence_gate2, fence_gate3, fence side 1, fence2, fence3, fence4, fence5, fence6, fence7, fence8, fence9, fence10, fence11, fence12, fence13, fence14, fence15, fence16,|רכיב קיים|
|buildings.tscn|Scenes/main.tscn|—|29 · buildings, building row, building_B_withoutBase2, building_B_withoutBase3, building_B_withoutBase4, MeshInstance3D, StaticBody3D, CollisionShape3D, building row2, building row|רכיב קיים|
|cars.tscn|Scenes/main.tscn|—|37 · cars, car_stationwagon, MeshInstance3D, StaticBody3D, CollisionShape3D, car_sedan, car_sedan2, car_stationwagon2, car_stationwagon3, car_hatchback, car_hatchback2, car_hatchba|רכיב קיים|
|character_body_3d_try1.tscn|אין הפניה ישירה|Scenes/character_body_3d.gd|6 · CharacterBody3D, CollisionShape3D, miti-full, AnimationPlayer2, DirectionalLight3D, Camera3D|שילוב לא ידוע|
|character_selection.tscn|אין הפניה ישירה|—|6 · Character_selection, Bg, Camera2D, Character_slot, TextureRect, select|שילוב לא ידוע|
|couch1.tscn|Scenes/rooms/Room515.tscn|—|2 · couch, CouchMesh|רכיב קיים|
|fence_2.tscn|borders.tscn|—|4 · fence2, MeshInstance3D, StaticBody3D, CollisionShape3D|רכיב קיים|
|fence_gate_2.tscn|borders.tscn|—|4 · fence_gate2, MeshInstance3D, StaticBody3D, CollisionShape3D|רכיב קיים|
|fridge_a_2.tscn|Scenes/rooms/Room515.tscn|—|4 · fridge_A2, fridge_A, fridge_A_door_bottom, fridge_A_door_top|רכיב קיים|
|generator_shed.tscn|Scenes/main.tscn|—|4 · GeneratorShed, Cube_014, Point, Cube_010|רכיב קיים|
|grass.tscn|Scenes/main.tscn|—|150 · grass, grass2, grass3, grass4, grass5, grass13, grass6, grass7, grass8, grass9, grass14, grass10, grass11, grass12, grass15, grass16, grass17, grass18, grass19, grass20, grass|רכיב קיים|
|guard.tscn|Scenes/main.tscn|—|7 · guard, Door_A2, wall_doorway2, wall_window_closed2, wall_window_closed3, wall2, roof-flat-awning-b|רכיב קיים|
|interaction/interaction area.tscn|אין הפניה ישירה|interaction/interaction_area.gd|1 · InteractionArea|שילוב לא ידוע|
|interaction/interactionManager.tscn|אין הפניה ישירה|interaction/interaction_manager.gd|2 · InteractionManager, Label3D|שילוב לא ידוע|
|miti_full.tscn|אין הפניה ישירה|—|8 · miti-full, Skeleton3D|שילוב לא ידוע|
|road.tscn|Scenes/main.tscn|—|24 · road, road_straight, road_straight20, road_straight2, road_straight3, road_straight4, road_straight6, road_straight5, road_straight7, road_straight9, road_straight10, road_str|רכיב קיים|
|Scenes/BuildingEntry.tscn|Scenes/main.tscn|Scenes/buildingEntry.gd|4 · BuildingEntry, EntryArea, CollisionShape3D, Label3D|רכיב קיים|
|Scenes/character_selection2.tscn|Scenes/video_stream_player.gd|Scripts/character_select.gd|11 · CanvasLayer, SelectedPreview, background, poti, matos, tziki, label_bg, name_label, start_button, CharacterSelect, character_sound_player|רכיב קיים|
|Scenes/characters/matos_ready.tscn|אין הפניה ישירה|—|1 · matos-ready|קיים|
|Scenes/characters/poti_ready.tscn|אין הפניה ישירה|—|2 · poti-ready, Skeleton3D|קיים|
|Scenes/characters/tziki_ready.tscn|אין הפניה ישירה|—|1 · tziki-ready|קיים|
|Scenes/introMovie.tscn|Scenes/startScene.gd|Scenes/video_stream_player.gd|3 · IntroMovie, Camera2D, VideoStreamPlayer|רכיב קיים|
|Scenes/main.tscn|Scripts/515in-door.gd, Scripts/basketball.gd, Scripts/character_select.gd, Scripts/dialogue_managerGPT.gd, catch_game.gd|—|241 · main, UiOverlay_tscn, OverlayMenu, WorldEnvironment, DirectionalLight3D, MeshInstance3D, StaticBody3D, CollisionShape3D, Player, trail, buildings, miran, BuildingEntry, Sprite|רכיב קיים|
|Scenes/menu/tab_dialog_history.tscn|Scripts/overlay_menu.gd|—|2 · TabDialogHistory, Label|רכיב קיים|
|Scenes/menu/tab_hidden_map.tscn|Scripts/overlay_menu.gd|—|2 · TabHiddenMap, Label|רכיב קיים|
|Scenes/menu/tab_inventory.tscn|Scripts/overlay_menu.gd|—|2 · TabInventory, Label|רכיב קיים|
|Scenes/menu/tab_map.tscn|Scripts/overlay_menu.gd|Scripts/tab_map.gd|22 · TabMap, bg, TextEdit, TextureRect, AreaNames, club, loti, guard, podol, biran, 515, may, sali, sado, avi, yogev, stav, bonos, makolet, kibos, bonos2, PlayerMarker|רכיב קיים|
|Scenes/overlay_menu.tscn|Scenes/main.tscn|Scripts/overlay_menu.gd|14 · OverlayMenu, BackgroundPanel, BackgroundImage, TabContentArea, LayoutContainer, TopBar, TabMap, TabDialog, TabHiddenMap, TabInventory, RightSideButtons, TopRight, SaveButton, |רכיב קיים|
|Scenes/Player.tscn|Scenes/main.tscn, Scenes/rooms/Room515.tscn|addons/proto_controller/proto_controller_wow.gd|5 · ProtoController, Collider, Head, Camera3D, CharacterSpawn|רכיב קיים|
|Scenes/rooms/games/basketball/basketball.tscn|Assets/rooms/dialogs/tali_room.json, Scenes/main.tscn|Scripts/basketball.gd|15 · basketball, Background, AimLine, Thrower, LaundryBasket, CanvasLayer, VBoxContainer, ScoreLabel, ThrowsLabel, PowerBar, UIOverlay, bg, MessageLabel, RetryButton, ExitButton|רכיב קיים|
|Scenes/rooms/games/basketball/cloth_ball.tscn|Scripts/basketball.gd|Scripts/cloth_ball.gd|3 · ClothBall, clothes, circle|רכיב קיים|
|Scenes/rooms/games/basketball/laundry_basket.tscn|Scenes/rooms/games/basketball/basketball.tscn|Scripts/laundry_basket.gd|8 · LaundryBasket, Sprite2D, StaticBody2D, CollisionShape2D, CollisionShape2D2, CollisionShape2D3, Area2D|רכיב קיים|
|Scenes/rooms/games/basketball/thrower.tscn|Scenes/rooms/games/basketball/basketball.tscn|Scripts/thrower.gd|3 · Thrower, Sprite, BallSocket|רכיב קיים|
|Scenes/rooms/games/catch/catch_game-items.tscn|catch_game.gd|Scenes/rooms/games/catch/catch_game_items.gd|3 · Item, CollisionShape2D, Sprite2D|רכיב קיים|
|Scenes/rooms/games/catch/catch_game.tscn|Assets/rooms/dialogs/shiran_room.json|catch_game.gd, catch-game-player.gd|21 · CatchGame, Background, Player, CollisionShape2D, Sprite2D, JumpSound, Ground, CollisionShape2D2, CollisionShape2D3, SpawnTimer, GameTimer, TimerLabel, ScoreLabel, UIOverlay, b|רכיב קיים|
|Scenes/rooms/games/fight/battle_scene.tscn|Scenes/main.tscn|Scripts/Fighter.gd, Scripts/battle_scene.gd|20 · BattleScene, Background, Player1, AnimatedSprite2D, HitBox, CollisionShape2D, Player2, UI, HealthBarPlayer1, HealthBarPlayer2, StartLabel, AudioStreamPlayer, gameMusic, startE|רכיב קיים|
|Scenes/rooms/games/fight/fight_player_hud.tscn|Scenes/rooms/games/fight/battle_scene.tscn|Scripts/fight_player_hud.gd|7 · FightPlayerHUD, HBoxContainer, HUDImageContainer, VBoxContainer, MarginContainer, ProgressBar, name_label|רכיב קיים|
|Scenes/rooms/miriRoom.tscn|Scenes/main.tscn|Scripts/dialogue_managerGPT.gd|20 · Node2D, miriRoom, RoomBackground, podol, DialogBox, OptionsContainer, Button, Button2, Button3, CharacterName, DialogText, QuestionInput, AskButton, ChatbotButton, GPTRequest,|רכיב קיים|
|Scenes/rooms/Room515.tscn|Scenes/main.tscn|Scripts/room_515.gd, Scripts/515in-door.gd|77 · Room515, Environment, Lighting, UiOverlay_tscn, Player, PlayerSpawn, NPCSpawns, poti_spawn, matos_spawn, tziki_spawn, RoomMesh, baseRoom, MainFloor, FrontWall, BackWall, LeftW|רכיב קיים|
|Scenes/rooms/ShiranRoom.tscn|Scenes/main.tscn|Scenes/rooms/shiran_room.gd, Scripts/dialogue_manager.gd|12 · Node2D, ShiranRoom, RoomBackground, shiran, mako, DialogBox, CharacterName, DialogText, OptionsContainer, Button, Button2, Button3|רכיב קיים|
|Scenes/rooms/taliRoom.tscn|Scenes/main.tscn|Scenes/rooms/tali_room.gd, Scripts/dialogue_manager.gd|12 · Node2D, taliRoom, RoomBackground, mali, mako, DialogBox, CharacterName, DialogText, OptionsContainer, Button, Button2, Button3|רכיב קיים|
|Scenes/start.tscn|אין הפניה ישירה|Scenes/startScene.gd|6 · Start, Background, MusicPlayer, LyricsLabel, NextButton, Label|קיים|
|Scenes/UIOverlay.tscn|Scenes/main.tscn, Scenes/rooms/Room515.tscn|Scripts/ui_overlay.gd|7 · UiOverlay_tscn, MarginContainer, HBoxContainer, HUDimageContainer, VBoxContainer, name_label, puzzles_label|רכיב קיים|

### מיקום מקומי של צמתים במתחם ובמבנים

|סצנה|צומת|XYZ ביחס להורה לפני סיבוב וקנה מידה של אבותיו|
|---|---|---|
|Scenes/main.tscn|./DirectionalLight3D| -2.09432, 4.94538, 0|
|Scenes/main.tscn|./MeshInstance3D| -4.33521, -0.352803, -0.480998|
|Scenes/main.tscn|MeshInstance3D/StaticBody3D/CollisionShape3D| 0.276885, 0.46, -0.100262|
|Scenes/main.tscn|./Player| -1.134, 0.25, 0|
|Scenes/main.tscn|buildings/miran/BuildingEntry| -0.343786, 0.0794084, -6.54169|
|Scenes/main.tscn|buildings/miran/Sprite3D| -0.341506, 0.787186, -6.66736|
|Scenes/main.tscn|buildings/miran/Sprite3D/Label3D| 0.0284863, -0.948641, -0.00149536|
|Scenes/main.tscn|buildings/515/BuildingEntry2| 1.21954, 0.0794084, -6.57655|
|Scenes/main.tscn|buildings/515/Sprite3D2| 1.23689, 0.787186, -6.66736|
|Scenes/main.tscn|buildings/515/Sprite3D2/Label3D| 0.0284863, -0.948641, -0.00149536|
|Scenes/main.tscn|buildings/bas/BuildingEntry2| 2.81291, 0.0794084, -6.57655|
|Scenes/main.tscn|buildings/bas/Sprite3D2| 2.83026, 0.787186, -6.66736|
|Scenes/main.tscn|buildings/bas/Sprite3D2/Label3D| 0.0284863, -0.948641, -0.00149536|
|Scenes/main.tscn|buildings/tali/BuildingEntry2| 0.801626, 0.0794084, -4.55921|
|Scenes/main.tscn|buildings/tali/Sprite3D2| 0.818976, 0.787186, -4.47294|
|Scenes/main.tscn|buildings/tali/Sprite3D2/Label3D| 0.0284863, -0.948641, -0.00149536|
|Scenes/main.tscn|buildings/club/longBottom| -2.144, -0.4, 9.393|
|Scenes/main.tscn|buildings/club/BuildingEntry2| -2.10641, 0.0794084, 8.07894|
|Scenes/main.tscn|buildings/club/Sprite3D2| -2.04709, 1.16243, 8.19998|
|Scenes/main.tscn|buildings/club/Sprite3D2/Label3D| 0.0284863, -0.948641, -0.00149536|
|Scenes/main.tscn|trees/trees1/grass-forest3| 3.6121, -0.15, -8.118|
|Scenes/main.tscn|trees/trees1/grass-forest4| 2.62515, -0.15, -8.118|
|Scenes/main.tscn|trees/trees1/grass-forest5| 1.63554, -0.15, -8.118|
|Scenes/main.tscn|trees/trees1/grass-forest6| 0.631329, -0.15, -8.118|
|Scenes/main.tscn|trees/trees1/grass-forest7| -0.482553, -0.15, -8.118|
|Scenes/main.tscn|trees/trees1/grass-forest8| -0.482553, -0.15, -7.28309|
|Scenes/main.tscn|trees/trees1/grass2| 0.0288733, -0.15, -8.11145|
|Scenes/main.tscn|trees/trees1/grass3| 1.14231, -0.15, -8.11145|
|Scenes/main.tscn|trees/trees1/grass4| 2.12872, -0.15, -8.11145|
|Scenes/main.tscn|trees/trees1/grass5| 3.05946, -0.15, -8.11145|
|Scenes/main.tscn|trees/trees1/grass6| 4.10126, -0.15, -8.11145|
|Scenes/main.tscn|trees/trees4/grass-forest2| 4.07672, -0.15, 3.22469|
|Scenes/main.tscn|trees/trees4/grass-forest3| 3.6121, -0.15, 3.22469|
|Scenes/main.tscn|trees/trees4/grass-forest4| 2.62515, -0.15, 3.22469|
|Scenes/main.tscn|trees/trees4/grass-forest5| 1.63554, -0.15, 3.22469|
|Scenes/main.tscn|trees/trees4/grass-forest6| 0.631329, -0.15, 3.22469|
|Scenes/main.tscn|trees/trees4/grass-forest7| -0.482553, -0.15, 3.22469|
|Scenes/main.tscn|trees/trees4/grass2| 0.0288733, -0.15, 3.23124|
|Scenes/main.tscn|trees/trees4/grass3| 1.14231, -0.15, 3.23124|
|Scenes/main.tscn|trees/trees4/grass4| 2.12872, -0.15, 3.23124|
|Scenes/main.tscn|trees/trees4/grass5| 3.05946, -0.15, 3.23124|
|Scenes/main.tscn|trees/trees4/grass6| 4.10124, -0.147355, 3.231|
|Scenes/main.tscn|trees/trees5/grass-forest4| -2.90702, -0.145, 5.55557|
|Scenes/main.tscn|trees/trees5/grass-forest5| -3.82333, -0.145, 5.55557|
|Scenes/main.tscn|trees/trees5/grass-forest6| -4.75316, -0.145, 5.55557|
|Scenes/main.tscn|trees/trees5/grass-forest7| -5.78454, -0.145, 5.55557|
|Scenes/main.tscn|trees/trees5/grass2| -5.31099, -0.145, 5.56068|
|Scenes/main.tscn|trees/trees5/grass3| -4.28002, -0.145, 5.56068|
|Scenes/main.tscn|trees/trees5/grass4| -3.36668, -0.145, 5.56068|
|Scenes/main.tscn|trees/trees5/grass5| -5.91851, -0.149563, 5.93988|
|Scenes/main.tscn|trees/trees5/grass6| -2.592, -0.19, 5.565|
|Scenes/main.tscn|trees/trees2/grass-forest2| 3.75671, -0.15, -2.88239|
|Scenes/main.tscn|trees/trees2/grass-forest3| 2.75726, -0.15, -2.88239|
|Scenes/main.tscn|trees/trees2/grass-forest4| 1.77031, -0.15, -2.88239|
|Scenes/main.tscn|trees/trees2/grass-forest5| 0.780696, -0.15, -2.88239|
|Scenes/main.tscn|trees/trees2/grass-forest6| -0.223515, -0.15, -2.88239|
|Scenes/main.tscn|trees/trees2/grass-forest7| -0.376636, -0.15, -3.60103|
|Scenes/main.tscn|trees/trees2/grass-forest8| -0.290454, -0.15, -3.91519|
|Scenes/main.tscn|trees/trees3/grass-forest2| 4.25806, -0.15, -2.04569|
|Scenes/main.tscn|trees/trees3/grass-forest8| 4.25806, -0.15, -2.9068|
|Scenes/main.tscn|trees/trees3/grass-forest3| 3.25861, -0.15, -2.04569|
|Scenes/main.tscn|trees/trees3/grass-forest4| 2.27165, -0.15, -2.04569|
|Scenes/main.tscn|trees/trees3/grass-forest5| 1.28204, -0.15, -2.04569|
|Scenes/main.tscn|trees/trees3/grass-forest6| 0.277833, -0.15, -2.04569|
|Scenes/main.tscn|trees/trees3/grass-forest7| -0.263092, -0.15, -2.04569|
|Scenes/main.tscn|grass/grass| 4.13965, -0.19, 6.41067|
|Scenes/main.tscn|grass/grass2| 4.14153, -0.19, 7.41134|
|Scenes/main.tscn|grass/grass3| 3.29878, -0.19, 6.91244|
|Scenes/main.tscn|grass/grass4| 3.58525, -0.19, 6.41388|
|Scenes/main.tscn|grass/grass5| 3.00227, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass13| 2.40997, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass6| 3.58273, -0.19, 8.38762|
|Scenes/main.tscn|grass/grass7| 3.5782, -0.19, 7.39822|
|Scenes/main.tscn|grass/grass8| 3.00696, -0.19, 8.38931|
|Scenes/main.tscn|grass/grass9| 2.1458, -0.19, 7.89848|
|Scenes/main.tscn|grass/grass14| 2.427, -0.19, 8.38|
|Scenes/main.tscn|grass/grass10| 4.15117, -0.19, 8.39177|
|Scenes/main.tscn|grass/grass11| 3.00762, -0.19, 7.41162|
|Scenes/main.tscn|grass/grass12| 2.14441, -0.19, 6.91354|
|Scenes/main.tscn|grass/grass15| 1.81016, -0.19, 6.41067|
|Scenes/main.tscn|grass/grass16| 1.81204, -0.19, 7.41134|
|Scenes/main.tscn|grass/grass17| 0.969294, -0.19, 6.91244|
|Scenes/main.tscn|grass/grass18| 1.25576, -0.19, 6.41388|
|Scenes/main.tscn|grass/grass19| 0.672778, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass20| 0.0804853, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass21| 1.25324, -0.19, 8.38762|
|Scenes/main.tscn|grass/grass22| 1.24871, -0.19, 7.39822|
|Scenes/main.tscn|grass/grass23| 0.677471, -0.19, 8.38931|
|Scenes/main.tscn|grass/grass24| -0.18369, -0.19, 7.89848|
|Scenes/main.tscn|grass/grass25| 0.0975115, -0.19, 8.38|
|Scenes/main.tscn|grass/grass26| 1.82169, -0.19, 8.39177|
|Scenes/main.tscn|grass/grass27| 0.678133, -0.19, 7.41162|
|Scenes/main.tscn|grass/grass28| -0.185079, -0.19, 6.91354|
|Scenes/main.tscn|grass/grass29| 2.14441, -0.19, 8.57344|
|Scenes/main.tscn|grass/grass30| 1.81204, -0.19, 9.07123|
|Scenes/main.tscn|grass/grass31| 0.969294, -0.19, 8.57234|
|Scenes/main.tscn|grass/grass32| 1.25324, -0.19, 10.0475|
|Scenes/main.tscn|grass/grass33| 1.24871, -0.19, 9.05812|
|Scenes/main.tscn|grass/grass34| 0.677471, -0.19, 10.0492|
|Scenes/main.tscn|grass/grass35| -0.18369, -0.19, 9.55838|
|Scenes/main.tscn|grass/grass36| 0.0975115, -0.19, 10.0399|
|Scenes/main.tscn|grass/grass37| 1.82169, -0.19, 10.0517|
|Scenes/main.tscn|grass/grass38| 0.678133, -0.19, 9.07152|
|Scenes/main.tscn|grass/grass39| -0.185079, -0.19, 8.57344|
|Scenes/main.tscn|grass/grass40| 2.1687, -0.19, 10.2556|
|Scenes/main.tscn|grass/grass41| 2.1687, -0.19, 9.68056|
|Scenes/main.tscn|grass/grass42| 2.1687, -0.19, 9.15523|
|Scenes/main.tscn|grass/grass43| 0.709757, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass44| 0.71445, -0.19, 8.38931|
|Scenes/main.tscn|grass/grass45| 0.715112, -0.19, 7.41162|
|Scenes/main.tscn|grass/grass46| -0.482353, -0.19, 6.41067|
|Scenes/main.tscn|grass/grass47| -0.480469, -0.19, 7.41134|
|Scenes/main.tscn|grass/grass48| -1.32322, -0.19, 6.91244|
|Scenes/main.tscn|grass/grass49| -1.03675, -0.19, 6.41388|
|Scenes/main.tscn|grass/grass50| -1.61973, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass51| -2.21202, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass52| -1.03927, -0.19, 8.38762|
|Scenes/main.tscn|grass/grass53| -1.0438, -0.19, 7.39822|
|Scenes/main.tscn|grass/grass54| -1.61504, -0.19, 8.38931|
|Scenes/main.tscn|grass/grass55| -2.4762, -0.19, 7.89848|
|Scenes/main.tscn|grass/grass56| -2.195, -0.19, 8.38|
|Scenes/main.tscn|grass/grass57| -0.470824, -0.19, 8.39177|
|Scenes/main.tscn|grass/grass58| -1.61438, -0.19, 7.41162|
|Scenes/main.tscn|grass/grass59| -2.47759, -0.19, 6.91354|
|Scenes/main.tscn|grass/grass60| -0.480469, -0.19, 9.07123|
|Scenes/main.tscn|grass/grass61| -1.32322, -0.19, 8.57234|
|Scenes/main.tscn|grass/grass62| -1.03927, -0.19, 10.0475|
|Scenes/main.tscn|grass/grass63| -1.0438, -0.19, 9.05812|
|Scenes/main.tscn|grass/grass64| -1.61504, -0.19, 10.0492|
|Scenes/main.tscn|grass/grass65| -2.4762, -0.19, 9.55838|
|Scenes/main.tscn|grass/grass66| -2.195, -0.19, 10.0399|
|Scenes/main.tscn|grass/grass67| -0.470824, -0.19, 10.0517|
|Scenes/main.tscn|grass/grass68| -1.61438, -0.19, 9.07152|
|Scenes/main.tscn|grass/grass69| -2.47759, -0.19, 8.57344|
|Scenes/main.tscn|grass/grass70| -0.123805, -0.19, 10.2556|
|Scenes/main.tscn|grass/grass71| -0.123805, -0.19, 9.68056|
|Scenes/main.tscn|grass/grass72| -0.123805, -0.19, 9.15523|
|Scenes/main.tscn|grass/grass73| -0.1518, -0.19, 6.91244|
|Scenes/main.tscn|grass/grass74| -1.04061, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass75| -0.443623, -0.19, 8.38931|
|Scenes/main.tscn|grass/grass76| -1.30478, -0.19, 7.89848|
|Scenes/main.tscn|grass/grass77| -0.442961, -0.19, 7.41162|
|Scenes/main.tscn|grass/grass78| -1.30617, -0.19, 6.91354|
|Scenes/main.tscn|grass/grass79| -1.64043, -0.19, 6.41067|
|Scenes/main.tscn|grass/grass80| -2.48129, -0.19, 6.91244|
|Scenes/main.tscn|grass/grass81| -2.19482, -0.19, 6.41388|
|Scenes/main.tscn|grass/grass149| -1.61117, -0.19, 5.67652|
|Scenes/main.tscn|grass/grass136| 4.13965, -0.19, 5.67651|
|Scenes/main.tscn|grass/grass137| 3.58525, -0.19, 5.67972|
|Scenes/main.tscn|grass/grass138| 3.00227, -0.19, 5.67946|
|Scenes/main.tscn|grass/grass139| 2.40997, -0.19, 5.67946|
|Scenes/main.tscn|grass/grass140| 1.81016, -0.19, 5.67651|
|Scenes/main.tscn|grass/grass141| 1.25576, -0.19, 5.67972|
|Scenes/main.tscn|grass/grass142| 0.672778, -0.19, 5.67946|
|Scenes/main.tscn|grass/grass143| 0.0804853, -0.19, 5.67946|
|Scenes/main.tscn|grass/grass144| 0.709757, -0.19, 5.67946|
|Scenes/main.tscn|grass/grass145| -0.482353, -0.19, 5.67651|
|Scenes/main.tscn|grass/grass146| -1.03675, -0.19, 5.67972|
|Scenes/main.tscn|grass/grass147| -1.04061, -0.19, 5.67946|
|Scenes/main.tscn|grass/grass148| -2.19482, -0.19, 5.67972|
|Scenes/main.tscn|grass/grass135| -2.52289, -0.19, 5.7485|
|Scenes/main.tscn|grass/grass82| -2.7778, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass83| -3.3701, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass84| -2.19734, -0.19, 8.38762|
|Scenes/main.tscn|grass/grass85| -2.20187, -0.19, 7.39822|
|Scenes/main.tscn|grass/grass86| -2.77311, -0.19, 8.38931|
|Scenes/main.tscn|grass/grass87| -3.63427, -0.19, 7.89848|
|Scenes/main.tscn|grass/grass88| -3.35307, -0.19, 8.38|
|Scenes/main.tscn|grass/grass89| -1.6289, -0.19, 8.39177|
|Scenes/main.tscn|grass/grass90| -2.77245, -0.19, 7.41162|
|Scenes/main.tscn|grass/grass91| -3.63566, -0.19, 6.91354|
|Scenes/main.tscn|grass/grass92| -1.63854, -0.19, 9.07123|
|Scenes/main.tscn|grass/grass93| -2.48129, -0.19, 8.57234|
|Scenes/main.tscn|grass/grass94| -2.20187, -0.19, 9.05812|
|Scenes/main.tscn|grass/grass95| -2.77311, -0.19, 10.0492|
|Scenes/main.tscn|grass/grass96| -3.63427, -0.19, 9.55838|
|Scenes/main.tscn|grass/grass97| -1.6289, -0.19, 10.0517|
|Scenes/main.tscn|grass/grass98| -2.77245, -0.19, 9.07152|
|Scenes/main.tscn|grass/grass99| -3.63566, -0.19, 8.57344|
|Scenes/main.tscn|grass/grass100| -1.28188, -0.19, 10.2556|
|Scenes/main.tscn|grass/grass101| -1.28188, -0.19, 9.68056|
|Scenes/main.tscn|grass/grass102| -1.28188, -0.19, 9.15523|
|Scenes/main.tscn|grass/grass103| -2.74083, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass104| -2.73613, -0.19, 8.38931|
|Scenes/main.tscn|grass/grass105| -2.73547, -0.19, 7.41162|
|Scenes/main.tscn|grass/grass106| -3.93294, -0.19, 6.41067|
|Scenes/main.tscn|grass/grass107| -3.93105, -0.19, 7.41134|
|Scenes/main.tscn|grass/grass108| -4.7738, -0.19, 6.91244|
|Scenes/main.tscn|grass/grass109| -4.48733, -0.19, 6.41388|
|Scenes/main.tscn|grass/grass110| -5.07031, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass111| -5.66261, -0.19, 6.41362|
|Scenes/main.tscn|grass/grass112| -4.48985, -0.19, 8.38762|
|Scenes/main.tscn|grass/grass113| -4.49438, -0.19, 7.39822|
|Scenes/main.tscn|grass/grass114| -5.06562, -0.19, 8.38931|
|Scenes/main.tscn|grass/grass115| -5.92678, -0.19, 7.89848|
|Scenes/main.tscn|grass/grass116| -5.64558, -0.19, 8.38|
|Scenes/main.tscn|grass/grass117| -3.92141, -0.19, 8.39177|
|Scenes/main.tscn|grass/grass118| -5.06496, -0.19, 7.41162|
|Scenes/main.tscn|grass/grass119| -5.92817, -0.19, 6.91354|
|Scenes/main.tscn|grass/grass120| -3.93105, -0.19, 9.07123|
|Scenes/main.tscn|grass/grass121| -4.7738, -0.19, 8.57234|
|Scenes/main.tscn|grass/grass122| -4.35805, -0.19, 10.0475|
|Scenes/main.tscn|grass/grass123| -4.49438, -0.19, 9.05812|
|Scenes/main.tscn|grass/grass124| -5.06562, -0.19, 10.0492|
|Scenes/main.tscn|grass/grass125| -5.92678, -0.19, 9.55838|
|Scenes/main.tscn|grass/grass126| -5.64558, -0.19, 10.0399|
|Scenes/main.tscn|grass/grass134| -5.97878, -0.19, 10.0502|
|Scenes/main.tscn|grass/grass127| -5.06496, -0.19, 9.07152|
|Scenes/main.tscn|grass/grass128| -5.92817, -0.19, 8.57344|
|Scenes/main.tscn|grass/grass129| -3.91108, -0.19, 10.0328|
|Scenes/main.tscn|grass/grass132| -3.34139, -0.19, 10.0328|
|Scenes/main.tscn|grass/grass133| -4.83566, -0.19, 10.0421|
|Scenes/main.tscn|grass/grass130| -3.57439, -0.19, 9.68056|
|Scenes/main.tscn|grass/grass131| -3.57439, -0.19, 9.15523|
|Scenes/main.tscn|./GeneratorShed| 3.42308, 0, 9.67573|
|Scenes/main.tscn|lamp/lamp| -5.91204, 0.0690558, -11.3881|
|Scenes/main.tscn|lamp/BuildingEntry2| -5.75365, 0.0794084, -11.2359|
|buildings.tscn|building row/building_B_withoutBase2| 0.237061, 0, -1.18454|
|buildings.tscn|building row/building_B_withoutBase3| 1.84294, 0, -1.18454|
|buildings.tscn|building row/building_B_withoutBase4| 3.44898, 0, -1.18454|
|buildings.tscn|building row/MeshInstance3D| 1.97044, 0.394465, -1.17684|
|buildings.tscn|building row/MeshInstance3D/StaticBody3D/CollisionShape3D| -0.124268, 0.915588, -0.000225067|
|buildings.tscn|building row2/building_B_withoutBase2| 0.237061, 0, 2.28062|
|buildings.tscn|building row2/building_B_withoutBase3| 1.84294, 0, 2.28062|
|buildings.tscn|building row2/building_B_withoutBase4| 3.44898, 0, 2.28062|
|buildings.tscn|building row2/MeshInstance3D| 1.97044, 0.394465, 2.27782|
|buildings.tscn|building row2/MeshInstance3D/StaticBody3D/CollisionShape3D| -0.124268, 0.915588, -0.000225067|
|buildings.tscn|building row3/building_B_withoutBase2| 0.237061, 0, -7.31504|
|buildings.tscn|building row3/building_B_withoutBase3| 1.84294, 0, -7.31504|
|buildings.tscn|building row3/building_B_withoutBase4| 3.44898, 0, -7.31504|
|buildings.tscn|building row3/MeshInstance3D| 1.97044, 0.394465, -7.30982|
|buildings.tscn|building row3/MeshInstance3D/StaticBody3D/CollisionShape3D| -0.124268, 0.915588, -0.000225067|
|buildings.tscn|building row4/building_B_withoutBase2| 0.237061, 0, -3.84988|
|buildings.tscn|building row4/building_B_withoutBase3| 1.84294, 0, -3.84988|
|buildings.tscn|building row4/building_B_withoutBase4| 3.44898, 0, -3.84988|
|buildings.tscn|building row4/MeshInstance3D| 1.97044, 0.394465, -3.84854|
|buildings.tscn|building row4/MeshInstance3D/StaticBody3D/CollisionShape3D| -0.124268, 0.915588, -0.000225067|
|Scenes/rooms/Room515.tscn|./Lighting| 0, 13.3548, 0|
|Scenes/rooms/Room515.tscn|./Player| -4.142, 1.07841, -5.62|
|Scenes/rooms/Room515.tscn|./PlayerSpawn| -4.79771, 0, -7.89066|
|Scenes/rooms/Room515.tscn|NPCSpawns/poti_spawn| -15.5776, 0, -7.53951|
|Scenes/rooms/Room515.tscn|NPCSpawns/matos_spawn| -9.69816, 0, 2.35831|
|Scenes/rooms/Room515.tscn|NPCSpawns/tziki_spawn| 7.74228, 0, 2.7161|
|Scenes/rooms/Room515.tscn|./RoomMesh| 0, 0, 0|
|Scenes/rooms/Room515.tscn|RoomMesh/baseRoom/MainFloor| 0, 0, 0|
|Scenes/rooms/Room515.tscn|RoomMesh/baseRoom/FrontWall| 0.0107553, 1.89967, -8.94298|
|Scenes/rooms/Room515.tscn|RoomMesh/baseRoom/BackWall| 0.0115168, 1.89967, 8.88986|
|Scenes/rooms/Room515.tscn|RoomMesh/baseRoom/LeftWall| -14.4836, 1.89967, 0|
|Scenes/rooms/Room515.tscn|RoomMesh/baseRoom/rightWall| 14.573, 1.89967, 0|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/wall2| -10.9831, 1.89967, -0.099|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/wall| -8.366, 1.89967, -6.359|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/wall3| -8.366, 1.89967, -0.760046|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/wall_doorway3| -8.35118, 0.0340554, -2.56142|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/bed_double_A4| -10.0296, 0, -6.25379|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/desk_decorated2| -13.794, 0, -1.71688|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/chair_desk_A2| -13.1544, 0, -1.32028|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/shelf_A_big2| -14.5064, 2.6274, -1.73967|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/shelf_A_big2/pin1| -0.199332, 0.448721, 0.407551|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/shelf_A_big2/bottle| 0.553911, 0.439517, 0.315226|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room1/shelf_A_big2/2girls| -0.273731, -0.974276, 0.315226|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room2| -0.00472069, 0, -0.000585556|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room2/wall| -10.979, 1.89967, 4.605|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room2/wall3| -4.951, 1.89967, 4.605|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room2/bed_double_A2| -9.28566, 0, 6.59793|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room2/wall_doorway4| -6.25237, 0.0340554, -0.155624|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room2/chair_desk_B2| -6.72382, 0.00371552, 6.81232|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room2/desk_large_decorated2| -5.9617, 0, 6.62205|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room3/wall2| 11.499, 1.89967, -0.099|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room3/wall| 8.432, 1.89967, -4.45049|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room4/wall2| 9.66643, 1.89967, -0.081|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room4/wall| 5.258, 1.89967, 4.605|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room4/wall3| 11.286, 1.89967, 4.605|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room4/wall_doorway5| 6.59236, 0.0340554, -0.0945321|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room4/bed_double_A3| 9.71098, 0, 6.59793|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room4/chair_C2| 9.7858, 0, 1.42819|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/room4/desk2| 10.4237, 2.38419e-07, 1.69085|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/bathroom1/wall2| -6.707, 1.89967, -4.022|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/bathroom1/wall| -5.106, 1.89967, -6.39313|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/bathroom1/Door_A3| -7.98552, 0, -3.95488|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/bathroom2/wall2| 6.82, 1.89967, -4.002|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/bathroom2/wall| 5.217, 1.89967, -6.39079|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/bathroom2/Door_A4| 6.99576, -1.43051e-06, -3.9333|
|Scenes/rooms/Room515.tscn|RoomMesh/rooms/bathroom2/Door_A5| 8.356, 0, -3.3332|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/armchair_pillows2| -4.09999, 0, 7.57443|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/couch_pillows2| -4.10018, 0.0109086, 5.16387|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/couch_pillows3| -4.10018, 0.0109086, 2.18368|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/pictureframe_large_B2| -4.84748, 2.18062, 5.26687|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/pictureframe_large_B2/Sprite3D| 0, 0, 0.15622|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/pictureframe_medium2| -4.86431, 2.30356, 1.99237|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/pictureframe_medium2/Sprite3D| 0, -0.0139713, 0.178637|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/bigwindow| 2.42889e-05, 1.73037, 8.78736|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/kitchencounter_straight_A_decorated2| 0.254478, 0.0485, -8.41901|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/kitchencounter_straight_A_backsplash2| 2.24546, 0.0485, -8.41334|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/kitchencounter_straight_decorated2| 4.0942, 0.0547643, -8.41244|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/Sprite3D| 2.16264, 2.62751, -8.84191|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/fridge_A3| 4.55126, -0.154137, -5.52964|
|Scenes/rooms/Room515.tscn|RoomMesh/Furniture/couch| 0, 0, 0|
|Scenes/rooms/Room515.tscn|./ExitArea| -2.48721, 0, -8.64351|
|Scenes/rooms/Room515.tscn|ExitArea/Door_A2| -1.91753, 0, -0.185972|
|Scenes/rooms/Room515.tscn|ExitArea/Door_A2/Label3D| 0.726027, 2.87956, 0.452125|
|Scenes/rooms/Room515.tscn|ExitArea/CollisionShape3D| -1.17456, 1.14736, 0.593923|

### תוויות מפה מתוך Scenes/menu/tab_map.tscn

|מזהה|כיתוב|כתיבת ביקור נמצאה|
|---|---|---|
|club|מועדון המעונות|לא|
|loti|צריף אב הבית|לא|
|guard|עמדת שמירה|לא|
|podol|פודול הג'יני|כן|
|biran|בירן ומאקו|כן|
|515|515|כן|
|may|מיא ולי|לא|
|sali|סאלי ותו|כן|
|sado|סאדו|לא|
|avi|אבי כזר|לא|
|yogev|מבקש דברים|לא|
|stav|סתיו ואאורה|לא|
|bonos|בונוס|לא|
|makolet|מכולת|לא|
|kibos|מכבסה|לא|
|bonos2|בונוס2|לא|

### מפתח פונקציות לפי שורת הגדרה

|קובץ|פונקציות|
|---|---|
|addons/merge_tool/merge_tool.gd|6 _enter_tree, 12 _exit_tree, 16 _on_merge_pressed|
|addons/proto_controller/proto_controller.gd|56 _ready, 61 _unhandled_input, 79 _physics_process, 125 rotate_look, 135 enable_freefly, 140 disable_freefly, 145 capture_mouse, 150 release_mouse, 157 check_input_mappings|
|addons/proto_controller/proto_controller_wow.gd|29 _ready, 45 _unhandled_input, 88 _physics_process, 143 play_anim|
|catch-game-player.gd|13 _ready, 16 load_player_sprites, 33 _physics_process, 39 handle_input, 51 apply_gravity, 55 move_and_update_sprite, 63 update_sprite_texture|
|catch_game.gd|19 _ready, 22 _process, 35 _on_spawn_timer_timeout, 52 _on_item_caught, 59 add_score, 65 update_score_label, 68 update_timer_label, 71 end_game, 94 save_mini_game_result, 107 show_win_screen, 113 show_lose_screen, 119 _on_retry_button_pressed, 122 _on_exit_button_pressed, 125 force_game_over, 138 reset_game|
|character.gd|—|
|character_body_3d_try_1.gd|7 _physics_process|
|interaction/interaction_area.gd|—|
|interaction/interaction_manager.gd|—|
|Scenes/buildingEntry.gd|8 _ready, 14 _on_body_entered, 22 _on_body_exited, 27 _process, 33 _on_entry_area_body_entered|
|Scenes/character_body_3d.gd|7 _physics_process|
|Scenes/rooms/games/catch/catch_game_items.gd|9 _ready, 19 create_collision_shape, 24 _physics_process, 27 _on_body_entered|
|Scenes/rooms/shiran_room.gd|5 _ready, 11 _process|
|Scenes/rooms/tali_room.gd|5 _ready, 11 _process|
|Scenes/startScene.gd|9 _ready, 16 load_lyrics, 21 _process, 33 _on_next_button_pressed|
|Scenes/video_stream_player.gd|6 _ready, 9 _on_video_finished, 12 _input|
|Scripts/515in-door.gd|8 _ready, 11 _process, 16 _on_body_entered, 22 _on_body_exited|
|Scripts/basketball.gd|18 _ready, 23 _on_basket_scored, 33 save_mini_game_result, 47 _process, 86 spawn_cloth, 92 update_ui, 96 show_end_game_ui, 103 _on_exit_pressed, 107 _on_retry_button_pressed, 111 _on_exit_button_pressed|
|Scripts/battle_scene.gd|8 _ready, 67 load_sprite_frames|
|Scripts/character_select.gd|13 _ready, 29 set_character_textures, 34 _select_character, 60 _on_start_pressed|
|Scripts/cloth_ball.gd|14 _ready, 26 _physics_process, 30 start_charging, 34 launch|
|Scripts/dialogue_manager.gd|14 _ready, 18 set_dialogue, 24 load_dialogue_file, 36 start_dialogue, 40 _input, 44 proceed_dialog, 55 show_dialog, 67 show_choices, 101 _on_choice_selected, 106 handle_action, 121 apply_text_variables|
|Scripts/dialogue_managerGPT.gd|25 _ready, 38 _on_password_submit, 50 show_initial_options, 59 _on_ask_pressed, 65 _on_chatbot_pressed, 68 _on_question_submitted, 80 send_gpt_request, 92 _on_response, 111 request_tts, 129 _on_tts_response, 150 save_to_history, 155 _on_chatbot_button_pressed|
|Scripts/fight_player_hud.gd|7 setup, 28 set_health|
|Scripts/Fighter.gd|23 _ready, 67 set_can_move, 70 set_is_player_controlled, 73 is_player_controlled, 76 set_health_bar, 79 set_opponent, 82 _process, 104 _unhandled_input, 137 setup_hitbox, 152 check_hit, 168 jump_kick, 210 attack, 224 _on_animation_finished, 232 take_damage, 272 die, 285 handle_ai|
|Scripts/GameState.gd|15 _unhandled_input, 19 add_item, 27 has_item, 30 save_game, 33 _on_exit_pressed|
|Scripts/laundry_basket.gd|5 _ready, 8 _on_body_entered|
|Scripts/overlay_menu.gd|11 _ready, 15 show_tab_map, 19 _connect_buttons, 27 _on_tab_map, 30 _on_tab_dialog, 33 _on_tab_hidden_map, 36 _on_tab_inventory, 39 _on_save_pressed, 43 _on_exit_pressed, 46 _load_tab, 51 free_children|
|Scripts/PlayerProgress.gd|—|
|Scripts/room_515.gd|5 _ready, 10 _process|
|Scripts/tab_map.gd|14 _ready, 18 _process, 21 update_marker_position, 41 update_labels|
|Scripts/thrower.gd|5 _ready, 9 load_frames, 33 play_idle, 36 play_throw, 41 get_throw_position|
|Scripts/ui_overlay.gd|7 _ready, 18 count_completed_games, 30 _on_exit_pressed|

## נספח ג — קטלוג משאבים

הנתיב כולל תיקיית מקור וסיומת. מקף מציין שלא אותרה הפניה ישירה בסקריפט, בסצנה או בהגדרות שנסרקו. הוא אינו מוכיח שהנכס מיותר. נתוני glTF ו־GLB נקראו מכותרת JSON. הסדר המספרי הוא רשתות / עורות / חומרים. לא בוצע רינדור או אימות משקולות. FBX ו־OBJ מופו לפי קובץ בלבד.
   Assets/characters/animation/matos/matos-ready.glb 1/1/1 dance, run   
   Assets/characters/animation/poti/poti-ready.glb 1/1/1 Armature, dance, jump, run, walk   
   Assets/characters/animation/tziki/tziki-ready.glb 1/1/1 dance, run   
### .JPG 1

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/rooms/tziki-wall2.JPG||Scenes/rooms/Room515.tscn|

### .bin 722

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/KayKit/gltf/base.bin||Assets/KayKit/gltf/base.gltf|
|Assets/KayKit/gltf/bench.bin||Assets/KayKit/gltf/bench.gltf|
|Assets/KayKit/gltf/box_A.bin||Assets/KayKit/gltf/box_A.gltf|
|Assets/KayKit/gltf/box_B.bin||Assets/KayKit/gltf/box_B.gltf|
|Assets/KayKit/gltf/building_A.bin||Assets/KayKit/gltf/building_A.gltf|
|Assets/KayKit/gltf/building_A_withoutBase.bin||Assets/KayKit/gltf/building_A_withoutBase.gltf|
|Assets/KayKit/gltf/building_B.bin||Assets/KayKit/gltf/building_B.gltf|
|Assets/KayKit/gltf/building_B_withoutBase.bin||Assets/KayKit/gltf/building_B_withoutBase.gltf|
|Assets/KayKit/gltf/building_C.bin||Assets/KayKit/gltf/building_C.gltf|
|Assets/KayKit/gltf/building_C_withoutBase.bin||Assets/KayKit/gltf/building_C_withoutBase.gltf|
|Assets/KayKit/gltf/building_D.bin||Assets/KayKit/gltf/building_D.gltf|
|Assets/KayKit/gltf/building_D_withoutBase.bin||Assets/KayKit/gltf/building_D_withoutBase.gltf|
|Assets/KayKit/gltf/building_E.bin||Assets/KayKit/gltf/building_E.gltf|
|Assets/KayKit/gltf/building_E_withoutBase.bin||Assets/KayKit/gltf/building_E_withoutBase.gltf|
|Assets/KayKit/gltf/building_F.bin||Assets/KayKit/gltf/building_F.gltf|
|Assets/KayKit/gltf/building_F_withoutBase.bin||Assets/KayKit/gltf/building_F_withoutBase.gltf|
|Assets/KayKit/gltf/building_G.bin||Assets/KayKit/gltf/building_G.gltf|
|Assets/KayKit/gltf/building_G_withoutBase.bin||Assets/KayKit/gltf/building_G_withoutBase.gltf|
|Assets/KayKit/gltf/building_H.bin||Assets/KayKit/gltf/building_H.gltf|
|Assets/KayKit/gltf/building_H_withoutBase.bin||Assets/KayKit/gltf/building_H_withoutBase.gltf|
|Assets/KayKit/gltf/bush.bin||Assets/KayKit/gltf/bush.gltf|
|Assets/KayKit/gltf/car_hatchback.bin||Assets/KayKit/gltf/car_hatchback.gltf|
|Assets/KayKit/gltf/car_police.bin||Assets/KayKit/gltf/car_police.gltf|
|Assets/KayKit/gltf/car_sedan.bin||Assets/KayKit/gltf/car_sedan.gltf|
|Assets/KayKit/gltf/car_stationwagon.bin||Assets/KayKit/gltf/car_stationwagon.gltf|
|Assets/KayKit/gltf/car_taxi.bin||Assets/KayKit/gltf/car_taxi.gltf|
|Assets/KayKit/gltf/dumpster.bin||Assets/KayKit/gltf/dumpster.gltf|
|Assets/KayKit/gltf/firehydrant.bin||Assets/KayKit/gltf/firehydrant.gltf|
|Assets/KayKit/gltf/road_corner.bin||Assets/KayKit/gltf/road_corner.gltf|
|Assets/KayKit/gltf/road_corner_curved.bin||Assets/KayKit/gltf/road_corner_curved.gltf|
|Assets/KayKit/gltf/road_junction.bin||Assets/KayKit/gltf/road_junction.gltf|
|Assets/KayKit/gltf/road_straight.bin||Assets/KayKit/gltf/road_straight.gltf|
|Assets/KayKit/gltf/road_straight_crossing.bin||Assets/KayKit/gltf/road_straight_crossing.gltf|
|Assets/KayKit/gltf/road_tsplit.bin||Assets/KayKit/gltf/road_tsplit.gltf|
|Assets/KayKit/gltf/streetlight.bin||Assets/KayKit/gltf/streetlight.gltf|
|Assets/KayKit/gltf/trafficlight_A.bin||Assets/KayKit/gltf/trafficlight_A.gltf|
|Assets/KayKit/gltf/trafficlight_B.bin||Assets/KayKit/gltf/trafficlight_B.gltf|
|Assets/KayKit/gltf/trafficlight_C.bin||Assets/KayKit/gltf/trafficlight_C.gltf|
|Assets/KayKit/gltf/trash_A.bin||Assets/KayKit/gltf/trash_A.gltf|
|Assets/KayKit/gltf/trash_B.bin||Assets/KayKit/gltf/trash_B.gltf|
|Assets/KayKit/gltf/watertower.bin||Assets/KayKit/gltf/watertower.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/base.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/base.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bench.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bench.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/box_A.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/box_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/box_B.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/box_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_A.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_A_withoutBase.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_A_withoutBase.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_B.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_B_withoutBase.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_B_withoutBase.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_C.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_C_withoutBase.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_C_withoutBase.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_D.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_D.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_D_withoutBase.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_D_withoutBase.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_E.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_E.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_E_withoutBase.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_E_withoutBase.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_F.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_F.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_F_withoutBase.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_F_withoutBase.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_G.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_G.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_G_withoutBase.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_G_withoutBase.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_H.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_H.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_H_withoutBase.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_H_withoutBase.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_A.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_B.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_C.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_hatchback.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_hatchback.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_police.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_police.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_sedan.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_sedan.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_stationwagon.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_stationwagon.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_taxi.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_taxi.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/dumpster.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/dumpster.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/firehydrant.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/firehydrant.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base_decorated_bushes.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base_decorated_bushes.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base_decorated_trees.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base_decorated_trees.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_corner.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_corner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_corner_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_corner_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_A.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_B.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_C.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight_decorated_A.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight_decorated_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight_decorated_B.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight_decorated_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_tsplit.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_tsplit.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_tsplit_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_tsplit_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_entry.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_entry.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_entry_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_entry_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_innerCorner.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_innerCorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_innerCorner_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_innerCorner_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_outerCorner.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_outerCorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_outerCorner_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_outerCorner_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_straight.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_straight.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_straight_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_straight_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_corner.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_corner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_corner_curved.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_corner_curved.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_junction.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_junction.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_straight.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_straight.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_straight_crossing.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_straight_crossing.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_tsplit.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_tsplit.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight_old_double.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight_old_double.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight_old_single.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight_old_single.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_A.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_B.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_C.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trash_A.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trash_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trash_B.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trash_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_A.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_B.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_C.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_D.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_D.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_E.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_E.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/watertower.bin||Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/watertower.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/armchair.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/armchair.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/armchair_pillows.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/armchair_pillows.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_double_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_double_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_double_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_double_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_single_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_single_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_single_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_single_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/book_set.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/book_set.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/book_single.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/book_single.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_medium_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_medium_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_small_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_small_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_medium_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_medium_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_medium_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_medium_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_small_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_small_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_small_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_small_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_A_wood.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_A_wood.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_B_wood.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_B_wood.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_desk_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_desk_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_desk_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_desk_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_stool.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_stool.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_stool_wood.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_stool_wood.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/couch.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/couch.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/couch_pillows.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/couch_pillows.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cup.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cup.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cup_pencils.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cup_pencils.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_large_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_large_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/gameconsole_handheld.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/gameconsole_handheld.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/keyboard.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/keyboard.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_desk.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_desk.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_desk_headphones.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_desk_headphones.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_standing.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_standing.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_table.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_table.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/monitor.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/monitor.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mouse.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mouse.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_large_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_large_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_large_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_large_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mug_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mug_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mug_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mug_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_large_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_large_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_large_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_large_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_standing_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_standing_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_standing_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_standing_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pillow_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pillow_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pillow_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pillow_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_oval_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_oval_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_oval_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_oval_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_stripes_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_stripes_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_stripes_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_stripes_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_A_big.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_A_big.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_A_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_A_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_large_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_large_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_small_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_small_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_low.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_low.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_low_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_low_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_medium_long.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_medium_long.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/arch.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/arch.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/arch_gate.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/arch_gate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bench.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bench.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bench_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bench_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_melted.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_melted.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_thin.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_thin.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_triple.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_triple.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_blue_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_blue_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_blue_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_blue_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_A_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_A_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_B_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_B_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_pink_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_pink_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_pink_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_pink_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_purple_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_purple_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_purple_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_purple_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candycorn.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candycorn.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/coffin.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/coffin.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/coffin_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/coffin_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/crypt.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/crypt.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_broken.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_broken.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_gate.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_gate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar_broken.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar_broken.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_seperate.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_seperate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_seperate_broken.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_seperate_broken.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt_grave.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt_grave.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_A_destroyed.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_A_destroyed.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravemarker_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravemarker_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravemarker_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravemarker_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravestone.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravestone.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/haybale.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/haybale.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lantern_hanging.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lantern_hanging.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lantern_standing.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lantern_standing.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_blue.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_blue.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_brown.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_brown.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_green.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_green.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_orange.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_orange.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_pink.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_pink.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_purple.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_purple.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/maze_short.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/maze_short.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/maze_tall.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/maze_tall.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_D.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_D.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pillar.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pillar.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pitchfork.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pitchfork.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/plaque.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/plaque.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/plaque_candles.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/plaque_candles.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post_lantern.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post_lantern.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post_skull.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post_skull.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange_jackolantern.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange_jackolantern.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow_jackolantern.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow_jackolantern.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/ribcage.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/ribcage.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/scarecrow.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/scarecrow.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/shrine.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/shrine.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/shrine_candles.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/shrine_candles.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_both.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_both.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_left.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_left.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_right.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_right.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/skull.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/skull.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/skull_candle.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/skull_candle.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tractor.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tractor.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_large_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_large_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wagon.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wagon.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wagon_hay.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wagon_hay.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wooden_gate.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wooden_gate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wooden_gate_halloween.bin||Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wooden_gate_halloween.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/armchair.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/armchair.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/armchair_pillows.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/armchair_pillows.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_double_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_double_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_double_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_double_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_single_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_single_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_single_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_single_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/book_set.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/book_set.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/book_single.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/book_single.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_medium_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_medium_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_small.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_small_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_small_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_medium_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_medium_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_medium_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_medium_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_small_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_small_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_small_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_small_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_A_wood.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_A_wood.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_B_wood.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_B_wood.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_C.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_stool.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_stool.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_stool_wood.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_stool_wood.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/couch.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/couch.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/couch_pillows.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/couch_pillows.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/lamp_standing.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/lamp_standing.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/lamp_table.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/lamp_table.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_large_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_large_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_large_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_large_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_C.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_standing_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_standing_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_standing_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_standing_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pillow_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pillow_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pillow_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pillow_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_oval_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_oval_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_oval_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_oval_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_stripes_A.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_stripes_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_stripes_B.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_stripes_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_A_big.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_A_big.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_A_small.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_A_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_large.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_large_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_large_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_small.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_small_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_small_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_low.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_low.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_medium_long.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_medium_long.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_small.bin||Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Ammo_Box.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Ammo_Box.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Ammo_Magazine.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Ammo_Magazine.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Bat.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Bat.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Bullet.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Bullet.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Can_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Can_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Can_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Can_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Large_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Large_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Large_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Large_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Small.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_A_Decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_A_Decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Dummy_Base.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Dummy_Base.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor_Dirt.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor_Dirt.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor_Prototype.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor_Prototype.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Pistol.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Pistol.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Rifle.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Rifle.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Sniper.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Sniper.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Locker.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Locker.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Locker_Decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Locker_Decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Large.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small_Decorated_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small_Decorated_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small_Decorated_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small_Decorated_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pillar_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pillar_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pillar_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pillar_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Beam.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Beam.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Cube.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Cube.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Cube_Small.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Cube_Small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Doorway.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Doorway.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Floor.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Floor.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Floor_Hole.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Floor_Hole.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Pillar.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Pillar.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half_InnerCorner.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half_InnerCorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half_OuterCorner.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half_OuterCorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_InnerCorner.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_InnerCorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_OuterCorner.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_OuterCorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Stairs.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Stairs.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Stairs_Half.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Stairs_Half.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Half.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Half.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_OpenCorner.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_OpenCorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Short.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Short.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Slope.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Slope.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Window.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Window.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium_Decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium_Decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium_long.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium_long.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_D.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_D.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_E.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_E.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_F.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_F.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_A_Decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_A_Decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_large_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_large_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_large_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_large_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Doorway.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Doorway.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Half.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Half.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Target.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Target.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Window_Closed.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Window_Closed.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Window_Open.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Window_Open.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Weaponrack.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Weaponrack.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Weaponrack_Decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Weaponrack_Decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Workbench.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Workbench.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Workbench_Decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Workbench_Decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl_dirty.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl_dirty.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_stool.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_stool.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_buns.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_buns.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_carrots.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_carrots.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_cheese.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_cheese.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_dough.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_dough.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_ham.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_ham.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_lettuce.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_lettuce.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_lid.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_lid.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_mushrooms.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_mushrooms.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_onions.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_onions.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_pepperoni.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_pepperoni.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_potatoes.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_potatoes.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_steak.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_steak.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_tomatoes.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_tomatoes.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/cuttingboard.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/cuttingboard.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/dishrack.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/dishrack.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/dishrack_plates.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/dishrack_plates.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/door_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/door_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/door_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/door_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/extractorhood.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/extractorhood.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_small_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_small_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_burger.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_burger.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_dinner.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_dinner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_chocolate.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_chocolate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_strawberry.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_strawberry.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_vanilla.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_vanilla.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun_bottom.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun_bottom.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun_top.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun_top.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_cooked.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_cooked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_trash.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_trash.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_uncooked.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_uncooked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot_chopped.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot_chopped.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot_pieces.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot_pieces.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_chopped.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_chopped.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_grated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_grated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_slice.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_slice.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_dough.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_dough.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_dough_base.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_dough_base.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham_cooked.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham_cooked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham_trash.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham_trash.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce_chopped.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce_chopped.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce_slice.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce_slice.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom_chopped.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom_chopped.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom_pieces.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom_pieces.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion_chopped.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion_chopped.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion_rings.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion_rings.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni_chopped.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni_chopped.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni_slices.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni_slices.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato_chopped.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato_chopped.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato_mashed.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato_mashed.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_steak.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_steak.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_steak_pieces.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_steak_pieces.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_sauce.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_sauce.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_slice.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_slice.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_slices.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_slices.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_vegetableburger_cooked.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_vegetableburger_cooked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_vegetableburger_uncooked.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_vegetableburger_uncooked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_cheese_plated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_cheese_plated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_cheese_slice.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_cheese_slice.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_mushroom_plated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_mushroom_plated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_mushroom_slice.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_mushroom_slice.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_pepperoni_plated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_pepperoni_plated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_pepperoni_slice.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_pepperoni_slice.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_stew.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_stew.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_vegetableburger.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_vegetableburger.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_A_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_A_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_cherries.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_cherries.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_cookiesticks.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_cookiesticks.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_decorated_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_decorated_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_decorated_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_decorated_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_chocolate.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_chocolate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_strawberry.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_strawberry.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_vanilla.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_vanilla.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_waffles.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_waffles.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cherry.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cherry.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cone.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cone.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cone_stacked.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cone_stacked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_chocolate.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_chocolate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_strawberry.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_strawberry.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_vanilla.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_vanilla.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_top.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_top.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cookiestick.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cookiestick.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_machine.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_machine.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_scoop.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_scoop.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_chocolate.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_chocolate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_strawberry.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_strawberry.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_vanilla.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_vanilla.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_waffle.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_waffle.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_medium.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_medium.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/ketchup.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/ketchup.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_half.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_half.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_half_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_half_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_half.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_half.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_half_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_half_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_backsplash.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_backsplash.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_backsplash_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_backsplash_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_backsplash.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_backsplash.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_backsplash_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_backsplash_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_backsplash.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_backsplash.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_backsplash_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_backsplash_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_backsplash.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_backsplash.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_backsplash_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_backsplash_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_decorated_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_decorated_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_backsplash.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_backsplash.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_backsplash_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_backsplash_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_decorated_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_decorated_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink_large_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink_large_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/knife.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/knife.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/menu.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/menu.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/mustard.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/mustard.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/oven.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/oven.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_006.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_006.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/papertowel.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/papertowel.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pillar_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pillar_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pillar_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pillar_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizza_oven.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizza_oven.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_closed.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_closed.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_open.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_open.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_stacked.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_stacked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate_dirty.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate_dirty.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_A_stew.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_A_stew.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_B_stew.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_B_stew.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/rollingpin.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/rollingpin.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/shelf_papertowel.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/shelf_papertowel.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/shelf_papertowel_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/shelf_papertowel_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/spoon.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/spoon.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stew_bowl.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stew_bowl.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stew_pot.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stew_pot.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi_countertop.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi_countertop.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_single.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_single.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_single_countertop.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_single_countertop.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_small_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_small_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_green.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_green.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_red.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_red.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_red_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_red_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/towelrail.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/towelrail.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_decorated_styleB.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_decorated_styleB.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_doorway.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_doorway.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_half.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_half.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_orderwindow.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_orderwindow.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_orderwindow_decorated.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_orderwindow_decorated.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_tiles_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_tiles_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_tiles_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_tiles_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed_curtains_green.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed_curtains_green.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed_curtains_red.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed_curtains_red.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_open.bin||Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_open.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_D.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_D.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_E.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_E.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_garage.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_garage.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A_packed.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A_packed.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A_stacked.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A_stacked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B_packed.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B_packed.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B_stacked.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B_stacked.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_D.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_D.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dome.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dome.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/drill_structure.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/drill_structure.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dropship.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dropship.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dropship_packed.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dropship_packed.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/eco_module.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/eco_module.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_base.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_base.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/landingpad_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/landingpad_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/landingpad_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/landingpad_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lights.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lights.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_cargo.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_cargo.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_carriage.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_carriage.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_command.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_command.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_frame.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_frame.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rock_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rock_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rock_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rock_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rocks_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rocks_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rocks_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rocks_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_base.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_base.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_C.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_C.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_solarpanels.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_solarpanels.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/solarpanel.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/solarpanel.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_large_sprinkler.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_large_sprinkler.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_small.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck_large.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck_large.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck_trailer.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck_trailer.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/structure_low.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/structure_low.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/structure_tall.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/structure_tall.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_low.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_low.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_low_curved.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_low_curved.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_mining.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_mining.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope_inner_corner.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope_inner_corner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope_outer_corner.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope_outer_corner.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_tall.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_tall.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_tall_curved.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_tall_curved.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_long_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_long_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_long_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_long_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_short_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_short_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_short_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_short_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_straight_A.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_straight_A.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_straight_B.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_straight_B.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/water_storage.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/water_storage.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/windturbine_low.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/windturbine_low.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/windturbine_tall.bin||Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/windturbine_tall.gltf|

### .fbx 392

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/KayKit/fbx/base.fbx||—|
|Assets/KayKit/fbx/bench.fbx||—|
|Assets/KayKit/fbx/box_A.fbx||—|
|Assets/KayKit/fbx/box_B.fbx||—|
|Assets/KayKit/fbx/building_A.fbx||—|
|Assets/KayKit/fbx/building_A_withoutBase.fbx||—|
|Assets/KayKit/fbx/building_B.fbx||—|
|Assets/KayKit/fbx/building_B_withoutBase.fbx||—|
|Assets/KayKit/fbx/building_C.fbx||—|
|Assets/KayKit/fbx/building_C_withoutBase.fbx||—|
|Assets/KayKit/fbx/building_D.fbx||—|
|Assets/KayKit/fbx/building_D_withoutBase.fbx||—|
|Assets/KayKit/fbx/building_E.fbx||—|
|Assets/KayKit/fbx/building_E_withoutBase.fbx||—|
|Assets/KayKit/fbx/building_F.fbx||—|
|Assets/KayKit/fbx/building_F_withoutBase.fbx||—|
|Assets/KayKit/fbx/building_G.fbx||—|
|Assets/KayKit/fbx/building_G_withoutBase.fbx||—|
|Assets/KayKit/fbx/building_H.fbx||—|
|Assets/KayKit/fbx/building_H_withoutBase.fbx||—|
|Assets/KayKit/fbx/bush.fbx||—|
|Assets/KayKit/fbx/car_hatchback.fbx||cars.tscn|
|Assets/KayKit/fbx/car_police.fbx||—|
|Assets/KayKit/fbx/car_sedan.fbx||cars.tscn|
|Assets/KayKit/fbx/car_stationwagon.fbx||cars.tscn|
|Assets/KayKit/fbx/car_taxi.fbx||—|
|Assets/KayKit/fbx/dumpster.fbx||—|
|Assets/KayKit/fbx/firehydrant.fbx||—|
|Assets/KayKit/fbx/road_corner.fbx||—|
|Assets/KayKit/fbx/road_corner_curved.fbx||road.tscn|
|Assets/KayKit/fbx/road_junction.fbx||—|
|Assets/KayKit/fbx/road_straight.fbx||road.tscn|
|Assets/KayKit/fbx/road_straight_crossing.fbx||—|
|Assets/KayKit/fbx/road_tsplit.fbx||—|
|Assets/KayKit/fbx/streetlight.fbx||—|
|Assets/KayKit/fbx/trafficlight_A.fbx||—|
|Assets/KayKit/fbx/trafficlight_B.fbx||—|
|Assets/KayKit/fbx/trafficlight_C.fbx||—|
|Assets/KayKit/fbx/trash_A.fbx||—|
|Assets/KayKit/fbx/trash_B.fbx||—|
|Assets/KayKit/fbx/watertower.fbx||—|
|Assets/KayKit/fbx (unity)/base.fbx||—|
|Assets/KayKit/fbx (unity)/bench.fbx||—|
|Assets/KayKit/fbx (unity)/box_A.fbx||—|
|Assets/KayKit/fbx (unity)/box_B.fbx||—|
|Assets/KayKit/fbx (unity)/building_A.fbx||—|
|Assets/KayKit/fbx (unity)/building_A_withoutBase.fbx||—|
|Assets/KayKit/fbx (unity)/building_B.fbx||—|
|Assets/KayKit/fbx (unity)/building_B_withoutBase.fbx||—|
|Assets/KayKit/fbx (unity)/building_C.fbx||—|
|Assets/KayKit/fbx (unity)/building_C_withoutBase.fbx||—|
|Assets/KayKit/fbx (unity)/building_D.fbx||—|
|Assets/KayKit/fbx (unity)/building_D_withoutBase.fbx||—|
|Assets/KayKit/fbx (unity)/building_E.fbx||—|
|Assets/KayKit/fbx (unity)/building_E_withoutBase.fbx||—|
|Assets/KayKit/fbx (unity)/building_F.fbx||—|
|Assets/KayKit/fbx (unity)/building_F_withoutBase.fbx||—|
|Assets/KayKit/fbx (unity)/building_G.fbx||—|
|Assets/KayKit/fbx (unity)/building_G_withoutBase.fbx||—|
|Assets/KayKit/fbx (unity)/building_H.fbx||—|
|Assets/KayKit/fbx (unity)/building_H_withoutBase.fbx||—|
|Assets/KayKit/fbx (unity)/bush.fbx||—|
|Assets/KayKit/fbx (unity)/car_hatchback.fbx||—|
|Assets/KayKit/fbx (unity)/car_police.fbx||—|
|Assets/KayKit/fbx (unity)/car_sedan.fbx||—|
|Assets/KayKit/fbx (unity)/car_stationwagon.fbx||—|
|Assets/KayKit/fbx (unity)/car_taxi.fbx||—|
|Assets/KayKit/fbx (unity)/dumpster.fbx||—|
|Assets/KayKit/fbx (unity)/firehydrant.fbx||—|
|Assets/KayKit/fbx (unity)/road_corner.fbx||—|
|Assets/KayKit/fbx (unity)/road_corner_curved.fbx||—|
|Assets/KayKit/fbx (unity)/road_junction.fbx||—|
|Assets/KayKit/fbx (unity)/road_straight.fbx||—|
|Assets/KayKit/fbx (unity)/road_straight_crossing.fbx||—|
|Assets/KayKit/fbx (unity)/road_tsplit.fbx||—|
|Assets/KayKit/fbx (unity)/streetlight.fbx||—|
|Assets/KayKit/fbx (unity)/trafficlight_A.fbx||—|
|Assets/KayKit/fbx (unity)/trafficlight_B.fbx||—|
|Assets/KayKit/fbx (unity)/trafficlight_C.fbx||—|
|Assets/KayKit/fbx (unity)/trash_A.fbx||—|
|Assets/KayKit/fbx (unity)/trash_B.fbx||—|
|Assets/KayKit/fbx (unity)/watertower.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/armchair.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/armchair_pillows.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/bed_double_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/bed_double_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/bed_single_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/bed_single_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/book_set.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/book_single.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/cabinet_medium.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/cabinet_medium_decorated.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/cabinet_small.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/cabinet_small_decorated.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/cactus_medium_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/cactus_medium_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/cactus_small_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/cactus_small_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/chair_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/chair_A_wood.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/chair_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/chair_B_wood.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/chair_C.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/chair_stool.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/chair_stool_wood.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/couch.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/couch_pillows.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/lamp_standing.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/lamp_table.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pictureframe_large_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pictureframe_large_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pictureframe_medium.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pictureframe_small_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pictureframe_small_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pictureframe_small_C.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pictureframe_standing_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pictureframe_standing_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pillow_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/pillow_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/rug_oval_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/rug_oval_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/rug_rectangle_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/rug_rectangle_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/rug_rectangle_stripes_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/rug_rectangle_stripes_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/shelf_A_big.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/shelf_A_small.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/shelf_B_large.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/shelf_B_large_decorated.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/shelf_B_small.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/shelf_B_small_decorated.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/table_low.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/table_medium.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/table_medium_long.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/table_small.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/armchair.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/armchair_pillows.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/bed_double_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/bed_double_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/bed_single_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/bed_single_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/book_set.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/book_single.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/cabinet_medium.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/cabinet_medium_decorated.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/cabinet_small.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/cabinet_small_decorated.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/cactus_medium_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/cactus_medium_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/cactus_small_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/cactus_small_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/chair_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/chair_A_wood.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/chair_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/chair_B_wood.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/chair_C.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/chair_stool.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/chair_stool_wood.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/couch.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/couch_pillows.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/lamp_standing.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/lamp_table.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pictureframe_large_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pictureframe_large_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pictureframe_medium.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pictureframe_small_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pictureframe_small_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pictureframe_small_C.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pictureframe_standing_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pictureframe_standing_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pillow_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/pillow_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/rug_oval_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/rug_oval_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/rug_rectangle_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/rug_rectangle_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/rug_rectangle_stripes_A.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/rug_rectangle_stripes_B.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/shelf_A_big.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/shelf_A_small.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/shelf_B_large.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/shelf_B_large_decorated.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/shelf_B_small.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/shelf_B_small_decorated.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/table_low.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/table_medium.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/table_medium_long.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/table_small.fbx||—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Character/Dummy.fbx||—|
|Assets/kenney/FBX format/building-block.fbx||—|
|Assets/kenney/FBX format/building-corner-bottom.fbx||—|
|Assets/kenney/FBX format/building-corner-top.fbx||—|
|Assets/kenney/FBX format/building-corner-window-middle.fbx||—|
|Assets/kenney/FBX format/building-corner-window-narrow.fbx||—|
|Assets/kenney/FBX format/building-corner-window-sill.fbx||—|
|Assets/kenney/FBX format/building-corner-window-top-round.fbx||—|
|Assets/kenney/FBX format/building-corner-window-top-square.fbx||—|
|Assets/kenney/FBX format/building-corner-window.fbx||—|
|Assets/kenney/FBX format/building-corner.fbx||—|
|Assets/kenney/FBX format/building-door-window-narrow.fbx||—|
|Assets/kenney/FBX format/building-door-window.fbx||—|
|Assets/kenney/FBX format/building-door.fbx||—|
|Assets/kenney/FBX format/building-edges-door.fbx||—|
|Assets/kenney/FBX format/building-sample-house-a.fbx||—|
|Assets/kenney/FBX format/building-sample-house-b.fbx||—|
|Assets/kenney/FBX format/building-sample-house-c.fbx||—|
|Assets/kenney/FBX format/building-sample-tower-a.fbx||—|
|Assets/kenney/FBX format/building-sample-tower-b.fbx||—|
|Assets/kenney/FBX format/building-sample-tower-c.fbx||—|
|Assets/kenney/FBX format/building-sample-tower-d.fbx||—|
|Assets/kenney/FBX format/building-steps-narrow-windows-round.fbx||—|
|Assets/kenney/FBX format/building-steps-narrow-windows.fbx||—|
|Assets/kenney/FBX format/building-steps-narrow.fbx||—|
|Assets/kenney/FBX format/building-steps-wide.fbx||—|
|Assets/kenney/FBX format/building-window-awnings.fbx||—|
|Assets/kenney/FBX format/building-window-balcony.fbx||—|
|Assets/kenney/FBX format/building-window-door-window-round.fbx||—|
|Assets/kenney/FBX format/building-window-door-window.fbx||—|
|Assets/kenney/FBX format/building-window-large-left.fbx||—|
|Assets/kenney/FBX format/building-window-large-middle.fbx||—|
|Assets/kenney/FBX format/building-window-large-right.fbx||—|
|Assets/kenney/FBX format/building-window-large.fbx||—|
|Assets/kenney/FBX format/building-window-left-sill.fbx||—|
|Assets/kenney/FBX format/building-window-left.fbx||—|
|Assets/kenney/FBX format/building-window-right-sill.fbx||—|
|Assets/kenney/FBX format/building-window-right.fbx||—|
|Assets/kenney/FBX format/building-window-sill.fbx||—|
|Assets/kenney/FBX format/building-window-wide-sill.fbx||—|
|Assets/kenney/FBX format/building-window-wide.fbx||—|
|Assets/kenney/FBX format/building-window.fbx||—|
|Assets/kenney/FBX format/building-windows-high-middle.fbx||—|
|Assets/kenney/FBX format/building-windows-high-top-round.fbx||—|
|Assets/kenney/FBX format/building-windows-high-top-square.fbx||—|
|Assets/kenney/FBX format/building-windows-round.fbx||—|
|Assets/kenney/FBX format/building-windows-sills-round.fbx||—|
|Assets/kenney/FBX format/building-windows-sills.fbx||—|
|Assets/kenney/FBX format/building-windows.fbx||—|
|Assets/kenney/FBX format/detail-ac-a.fbx||—|
|Assets/kenney/FBX format/detail-ac-b.fbx||—|
|Assets/kenney/FBX format/door-brown-glass.fbx||—|
|Assets/kenney/FBX format/door-brown-window.fbx||—|
|Assets/kenney/FBX format/door-brown.fbx||—|
|Assets/kenney/FBX format/door-white-glass.fbx||—|
|Assets/kenney/FBX format/door-white-window.fbx||—|
|Assets/kenney/FBX format/door-white.fbx||—|
|Assets/kenney/FBX format/roof-flat-awning-a.fbx||—|
|Assets/kenney/FBX format/roof-flat-awning-b.fbx||guard.tscn|
|Assets/kenney/FBX format/roof-flat-awning-c.fbx||—|
|Assets/kenney/FBX format/roof-flat-border-center-corner.fbx||—|
|Assets/kenney/FBX format/roof-flat-border-center.fbx||—|
|Assets/kenney/FBX format/roof-flat-border-corner-slanted-passage.fbx||—|
|Assets/kenney/FBX format/roof-flat-border-corner-slanted.fbx||—|
|Assets/kenney/FBX format/roof-flat-border-corner.fbx||—|
|Assets/kenney/FBX format/roof-flat-border-end.fbx||—|
|Assets/kenney/FBX format/roof-flat-border-side.fbx||—|
|Assets/kenney/FBX format/roof-flat-border-straight.fbx||—|
|Assets/kenney/FBX format/roof-flat-center.fbx||—|
|Assets/kenney/FBX format/roof-flat-corner-high.fbx||—|
|Assets/kenney/FBX format/roof-flat-corner.fbx||—|
|Assets/kenney/FBX format/roof-flat-detail-a.fbx||—|
|Assets/kenney/FBX format/roof-flat-detail-b.fbx||—|
|Assets/kenney/FBX format/roof-flat-detail-c.fbx||—|
|Assets/kenney/FBX format/roof-flat-detail-d.fbx||—|
|Assets/kenney/FBX format/roof-flat-top.fbx||—|
|Assets/kenney/FBX format/roof-gable-corner.fbx||—|
|Assets/kenney/FBX format/roof-gable-end.fbx||—|
|Assets/kenney/FBX format/roof-gable.fbx||—|
|Assets/kenney/FBX format/roof-slanted-corner-a.fbx||—|
|Assets/kenney/FBX format/roof-slanted-corner-b.fbx||—|
|Assets/kenney/FBX format/roof-slanted-corner-c.fbx||—|
|Assets/kenney/FBX format/roof-slanted-corner-inner.fbx||—|
|Assets/kenney/FBX format/roof-slanted-detail.fbx||—|
|Assets/kenney/FBX format/roof-slanted-flat.fbx||—|
|Assets/kenney/FBX format/roof-slanted-window.fbx||—|
|Assets/kenney/FBX format/roof-slanted.fbx||—|
|Assets/kenney/FBX format/window-brown-detailed.fbx||—|
|Assets/kenney/FBX format/window-brown-large.fbx||—|
|Assets/kenney/FBX format/window-brown-narrow.fbx||—|
|Assets/kenney/FBX format/window-brown-round-low.fbx||—|
|Assets/kenney/FBX format/window-brown-round-middle.fbx||—|
|Assets/kenney/FBX format/window-brown-round-narrow.fbx||—|
|Assets/kenney/FBX format/window-brown-round-top.fbx||—|
|Assets/kenney/FBX format/window-brown-round-wide.fbx||—|
|Assets/kenney/FBX format/window-brown-tall.fbx||—|
|Assets/kenney/FBX format/window-brown-wide.fbx||—|
|Assets/kenney/FBX format/window-brown.fbx||—|
|Assets/kenney/FBX format/window-white-detailed.fbx||—|
|Assets/kenney/FBX format/window-white-large.fbx||—|
|Assets/kenney/FBX format/window-white-narrow.fbx||—|
|Assets/kenney/FBX format/window-white-round-low.fbx||—|
|Assets/kenney/FBX format/window-white-round-middle.fbx||—|
|Assets/kenney/FBX format/window-white-round-narrow.fbx||—|
|Assets/kenney/FBX format/window-white-round-top.fbx||—|
|Assets/kenney/FBX format/window-white-round-wide.fbx||—|
|Assets/kenney/FBX format/window-white-tall.fbx||—|
|Assets/kenney/FBX format/window-white-wide.fbx||—|
|Assets/kenney/FBX format/window-white.fbx||—|
|Assets/kenney/more/FBX format/bridge.fbx||—|
|Assets/kenney/more/FBX format/building-archery.fbx||—|
|Assets/kenney/more/FBX format/building-cabin.fbx||—|
|Assets/kenney/more/FBX format/building-castle.fbx||—|
|Assets/kenney/more/FBX format/building-dock.fbx||—|
|Assets/kenney/more/FBX format/building-farm.fbx||—|
|Assets/kenney/more/FBX format/building-house.fbx||—|
|Assets/kenney/more/FBX format/building-market.fbx||—|
|Assets/kenney/more/FBX format/building-mill.fbx||—|
|Assets/kenney/more/FBX format/building-mine.fbx||—|
|Assets/kenney/more/FBX format/building-port.fbx||—|
|Assets/kenney/more/FBX format/building-sheep.fbx||—|
|Assets/kenney/more/FBX format/building-smelter.fbx||—|
|Assets/kenney/more/FBX format/building-tower.fbx||—|
|Assets/kenney/more/FBX format/building-village.fbx||—|
|Assets/kenney/more/FBX format/building-wall.fbx||—|
|Assets/kenney/more/FBX format/building-walls.fbx||—|
|Assets/kenney/more/FBX format/building-watermill.fbx||—|
|Assets/kenney/more/FBX format/building-wizard-tower.fbx||—|
|Assets/kenney/more/FBX format/dirt-lumber.fbx||—|
|Assets/kenney/more/FBX format/dirt.fbx||—|
|Assets/kenney/more/FBX format/grass-forest.fbx||—|
|Assets/kenney/more/FBX format/grass-hill.fbx||—|
|Assets/kenney/more/FBX format/grass.fbx||grass.tscn|
|Assets/kenney/more/FBX format/path-corner-sharp.fbx||—|
|Assets/kenney/more/FBX format/path-corner.fbx||—|
|Assets/kenney/more/FBX format/path-crossing.fbx||—|
|Assets/kenney/more/FBX format/path-end.fbx||—|
|Assets/kenney/more/FBX format/path-intersectionA.fbx||—|
|Assets/kenney/more/FBX format/path-intersectionB.fbx||—|
|Assets/kenney/more/FBX format/path-intersectionC.fbx||—|
|Assets/kenney/more/FBX format/path-intersectionD.fbx||—|
|Assets/kenney/more/FBX format/path-intersectionE.fbx||—|
|Assets/kenney/more/FBX format/path-intersectionF.fbx||—|
|Assets/kenney/more/FBX format/path-intersectionG.fbx||—|
|Assets/kenney/more/FBX format/path-intersectionH.fbx||—|
|Assets/kenney/more/FBX format/path-square-end.fbx||—|
|Assets/kenney/more/FBX format/path-square.fbx||—|
|Assets/kenney/more/FBX format/path-start.fbx||—|
|Assets/kenney/more/FBX format/path-straight.fbx||—|
|Assets/kenney/more/FBX format/river-corner-sharp.fbx||—|
|Assets/kenney/more/FBX format/river-corner.fbx||—|
|Assets/kenney/more/FBX format/river-crossing.fbx||—|
|Assets/kenney/more/FBX format/river-end.fbx||—|
|Assets/kenney/more/FBX format/river-intersectionA.fbx||—|
|Assets/kenney/more/FBX format/river-intersectionB.fbx||—|
|Assets/kenney/more/FBX format/river-intersectionC.fbx||—|
|Assets/kenney/more/FBX format/river-intersectionD.fbx||—|
|Assets/kenney/more/FBX format/river-intersectionE.fbx||—|
|Assets/kenney/more/FBX format/river-intersectionF.fbx||—|
|Assets/kenney/more/FBX format/river-intersectionG.fbx||—|
|Assets/kenney/more/FBX format/river-intersectionH.fbx||—|
|Assets/kenney/more/FBX format/river-start.fbx||—|
|Assets/kenney/more/FBX format/river-straight.fbx||—|
|Assets/kenney/more/FBX format/sand-desert.fbx||—|
|Assets/kenney/more/FBX format/sand-rocks.fbx||—|
|Assets/kenney/more/FBX format/sand.fbx||—|
|Assets/kenney/more/FBX format/stone-hill.fbx||—|
|Assets/kenney/more/FBX format/stone-mountain.fbx||—|
|Assets/kenney/more/FBX format/stone-rocks.fbx||—|
|Assets/kenney/more/FBX format/stone.fbx||—|
|Assets/kenney/more/FBX format/unit-house.fbx||—|
|Assets/kenney/more/FBX format/unit-mansion.fbx||—|
|Assets/kenney/more/FBX format/unit-mill.fbx||—|
|Assets/kenney/more/FBX format/unit-ship-large.fbx||—|
|Assets/kenney/more/FBX format/unit-ship.fbx||—|
|Assets/kenney/more/FBX format/unit-tower.fbx||—|
|Assets/kenney/more/FBX format/unit-tree.fbx||—|
|Assets/kenney/more/FBX format/unit-wall-tower.fbx||—|
|Assets/kenney/more/FBX format/water-island.fbx||—|
|Assets/kenney/more/FBX format/water-rocks.fbx||—|
|Assets/kenney/more/FBX format/water.fbx||—|
|Assets/moti/moti@Angry.fbx||—|
|Assets/moti/moti@Capoeira.fbx||—|
|Assets/moti/moti@Catwalk Walking.fbx||—|
|Assets/moti/moti@Dancing Twerk.fbx||—|
|Assets/moti/moti@Defeated.fbx||—|
|Assets/moti/moti@Flair.fbx||—|
|Assets/moti/moti@Hip Hop Dancing.fbx||—|
|Assets/moti/moti@Joyful Jump.fbx||—|
|Assets/moti/moti@Jump Backward.fbx||—|
|Assets/moti/moti@Jump Forward.fbx||—|
|Assets/moti/moti@Jumping.fbx||—|
|Assets/moti/moti@Praying.fbx||—|
|Assets/moti/moti@Shuffling.fbx||—|
|Assets/moti/moti@Sneak Walk.fbx||—|
|Assets/moti/moti@Standing Idle.fbx||—|
|Assets/moti/moti@T-Pose.fbx||—|
|Assets/moti/moti@Thinking.fbx||—|
|Assets/moti/moti@Walking.fbx||—|
|Assets/moti/moti@Zombie Stumbling.fbx||—|
|Assets/rooms/couch.fbx||couch1.tscn|
|Assets/single/Barrier_6M.fbx||barrier_6m.tscn|
|Assets/single/GeneratorShed.fbx||generator_shed.tscn|

### .glb 189

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/Character_selection/ani/miti-full.glb|7/7/7 Angry, JumpBackward, JumpForward, Jumping, Standing, Tpose, Walking|character_body_3d_try1.tscn, miti_full.tscn|
|Assets/characters/animation/matos/matos-ready.glb|1/1/1 dance, run|Scenes/characters/matos_ready.tscn|
|Assets/characters/animation/poti/poti-ready.glb|1/1/1 Armature, dance, jump, run, walk|Scenes/characters/poti_ready.tscn|
|Assets/characters/animation/tziki/tziki-ready.glb|1/1/1 dance, run|Scenes/characters/tziki_ready.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Character/Dummy.glb|8/1/1 1H_Melee_Attack_Chop, 1H_Melee_Attack_Slice_Diagonal, 1H_Melee_Attack_Slice_Horizontal, 1H_Melee_Attack_Stab, 1H_Ranged_Aiming, 1H_Ranged_Reload, 1H_Ranged_Shoot, 1H_Ranged_Shooting, 2H_Melee_Attack_Chop, 2H_Melee_Attack_Slice, 2H_Melee_Attack_Spin, 2H_Melee_Attack_Spinning, 2H_Melee_Attack_Stab, 2H_Melee_Idle, 2H_Ranged_Aiming, 2H_Ranged_Reload, 2H_Ranged_Shoot, 2H_Ranged_Shooting, Block, Block_Attack, Block_Hit, Blocking, Cheer, Death_A, Death_A_Pose, Death_B, Death_B_Pose, Dodge_Backward, Dodge_Forward, Dodge_Left, Dodge_Right, Dualwield_Melee_Attack_Chop, Dualwield_Melee_Attack_Slice, Dualwield_Melee_Attack_Stab, Hit_A, Hit_B, Idle, Interact, Jump_Full_Long, Jump_Full_Short, Jump_Idle, Jump_Land, Jump_Start, Lie_Down, Lie_Idle, Lie_Pose, Lie_StandUp, PickUp, Running_A, Running_B, Running_Strafe_Left, Running_Strafe_Right, Sit_Chair_Down, Sit_Chair_Idle, Sit_Chair_Pose, Sit_Chair_StandUp, Sit_Floor_Down, Sit_Floor_Idle, Sit_Floor_Pose, Sit_Floor_StandUp, Spellcast_Long, Spellcast_Raise, Spellcast_Shoot, Spellcasting, T-Pose, Throw, Unarmed_Idle, Unarmed_Melee_Attack_Kick, Unarmed_Melee_Attack_Punch_A, Unarmed_Melee_Attack_Punch_B, Unarmed_Pose, Use_Item, Walking_A, Walking_B, Walking_Backwards, Walking_C|—|
|Assets/kenney/GLB format/building-block.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner-bottom.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner-top.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner-window-middle.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner-window-narrow.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner-window-sill.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner-window-top-round.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner-window-top-square.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner-window.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-corner.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-door-window-narrow.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-door-window.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-door.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-edges-door.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-sample-house-a.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-sample-house-b.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-sample-house-c.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-sample-tower-a.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-sample-tower-b.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-sample-tower-c.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-sample-tower-d.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-steps-narrow-windows-round.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-steps-narrow-windows.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-steps-narrow.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-steps-wide.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-awnings.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-balcony.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-door-window-round.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-door-window.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-large-left.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-large-middle.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-large-right.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-large.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-left-sill.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-left.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-right-sill.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-right.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-sill.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-wide-sill.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window-wide.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-window.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-windows-high-middle.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-windows-high-top-round.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-windows-high-top-square.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-windows-round.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-windows-sills-round.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-windows-sills.glb|1/0/1 |—|
|Assets/kenney/GLB format/building-windows.glb|1/0/1 |—|
|Assets/kenney/GLB format/detail-ac-a.glb|1/0/1 |—|
|Assets/kenney/GLB format/detail-ac-b.glb|1/0/1 |—|
|Assets/kenney/GLB format/door-brown-glass.glb|1/0/1 |—|
|Assets/kenney/GLB format/door-brown-window.glb|1/0/1 |—|
|Assets/kenney/GLB format/door-brown.glb|1/0/1 |—|
|Assets/kenney/GLB format/door-white-glass.glb|1/0/1 |—|
|Assets/kenney/GLB format/door-white-window.glb|1/0/1 |—|
|Assets/kenney/GLB format/door-white.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-awning-a.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-awning-b.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-awning-c.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-border-center-corner.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-border-center.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-border-corner-slanted-passage.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-border-corner-slanted.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-border-corner.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-border-end.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-border-side.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-border-straight.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-center.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-corner-high.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-corner.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-detail-a.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-detail-b.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-detail-c.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-detail-d.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-flat-top.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-gable-corner.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-gable-end.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-gable.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-slanted-corner-a.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-slanted-corner-b.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-slanted-corner-c.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-slanted-corner-inner.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-slanted-detail.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-slanted-flat.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-slanted-window.glb|1/0/1 |—|
|Assets/kenney/GLB format/roof-slanted.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-detailed.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-large.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-narrow.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-round-low.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-round-middle.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-round-narrow.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-round-top.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-round-wide.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-tall.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown-wide.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-brown.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-detailed.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-large.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-narrow.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-round-low.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-round-middle.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-round-narrow.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-round-top.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-round-wide.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-tall.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white-wide.glb|1/0/1 |—|
|Assets/kenney/GLB format/window-white.glb|1/0/1 |—|
|Assets/kenney/more/ChainlinkFence_Kit.glb|76/0/2 |—|
|Assets/kenney/more/GLB format/bridge.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-archery.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-cabin.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-castle.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-dock.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-farm.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-house.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-market.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-mill.glb|2/0/1 animation|—|
|Assets/kenney/more/GLB format/building-mine.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-port.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-sheep.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-smelter.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-tower.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-village.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-wall.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-walls.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/building-watermill.glb|2/0/1 animation|—|
|Assets/kenney/more/GLB format/building-wizard-tower.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/dirt-lumber.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/dirt.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/grass-forest.glb|1/0/1 |Scenes/main.tscn|
|Assets/kenney/more/GLB format/grass-hill.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/grass.glb|1/0/1 |Scenes/main.tscn|
|Assets/kenney/more/GLB format/path-corner-sharp.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-corner.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-crossing.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-end.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-intersectionA.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-intersectionB.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-intersectionC.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-intersectionD.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-intersectionE.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-intersectionF.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-intersectionG.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-intersectionH.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-square-end.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-square.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-start.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/path-straight.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-corner-sharp.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-corner.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-crossing.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-end.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-intersectionA.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-intersectionB.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-intersectionC.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-intersectionD.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-intersectionE.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-intersectionF.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-intersectionG.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-intersectionH.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-start.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/river-straight.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/sand-desert.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/sand-rocks.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/sand.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/stone-hill.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/stone-mountain.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/stone-rocks.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/stone.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/unit-house.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/unit-mansion.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/unit-mill.glb|2/0/1 animation|—|
|Assets/kenney/more/GLB format/unit-ship-large.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/unit-ship.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/unit-tower.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/unit-tree.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/unit-wall-tower.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/water-island.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/water-rocks.glb|1/0/1 |—|
|Assets/kenney/more/GLB format/water.glb|1/0/1 |—|
|Assets/rooms/crt_tv.glb|9/0/3 |—|
|Assets/single/genie_lamp/lamp.glb|2/0/1 |Scenes/main.tscn|
|Assets/single/longBottom.glb|13/0/7 |Scenes/main.tscn|

### .gltf 722

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/KayKit/gltf/base.gltf|1/0/1 |—|
|Assets/KayKit/gltf/bench.gltf|1/0/1 |—|
|Assets/KayKit/gltf/box_A.gltf|1/0/1 |—|
|Assets/KayKit/gltf/box_B.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_A.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_A_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_B.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_B_withoutBase.gltf|1/0/1 |buildings.tscn|
|Assets/KayKit/gltf/building_C.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_C_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_D.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_D_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_E.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_E_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_F.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_F_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_G.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_G_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_H.gltf|1/0/1 |—|
|Assets/KayKit/gltf/building_H_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit/gltf/bush.gltf|1/0/1 |—|
|Assets/KayKit/gltf/car_hatchback.gltf|5/0/1 |—|
|Assets/KayKit/gltf/car_police.gltf|5/0/1 |—|
|Assets/KayKit/gltf/car_sedan.gltf|5/0/1 |—|
|Assets/KayKit/gltf/car_stationwagon.gltf|5/0/1 |—|
|Assets/KayKit/gltf/car_taxi.gltf|5/0/1 |—|
|Assets/KayKit/gltf/dumpster.gltf|1/0/1 |—|
|Assets/KayKit/gltf/firehydrant.gltf|1/0/1 |—|
|Assets/KayKit/gltf/road_corner.gltf|1/0/1 |—|
|Assets/KayKit/gltf/road_corner_curved.gltf|1/0/1 |—|
|Assets/KayKit/gltf/road_junction.gltf|1/0/1 |—|
|Assets/KayKit/gltf/road_straight.gltf|1/0/1 |—|
|Assets/KayKit/gltf/road_straight_crossing.gltf|1/0/1 |—|
|Assets/KayKit/gltf/road_tsplit.gltf|1/0/1 |—|
|Assets/KayKit/gltf/streetlight.gltf|1/0/1 |—|
|Assets/KayKit/gltf/trafficlight_A.gltf|1/0/1 |—|
|Assets/KayKit/gltf/trafficlight_B.gltf|1/0/1 |—|
|Assets/KayKit/gltf/trafficlight_C.gltf|1/0/1 |—|
|Assets/KayKit/gltf/trash_A.gltf|1/0/1 |—|
|Assets/KayKit/gltf/trash_B.gltf|1/0/1 |—|
|Assets/KayKit/gltf/watertower.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/base.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bench.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/box_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/box_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_A_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_B_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_C_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_D.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_D_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_E.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_E_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_F.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_F_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_G.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_G_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_H.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_H_withoutBase.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_hatchback.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_police.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_sedan.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_stationwagon.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_taxi.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/dumpster.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/firehydrant.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base_decorated_bushes.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base_decorated_trees.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_corner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_corner_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight_decorated_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight_decorated_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_tsplit.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_tsplit_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_entry.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_entry_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_innerCorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_innerCorner_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_outerCorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_outerCorner_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_straight.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_straight_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_corner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_corner_curved.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_junction.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_straight.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_straight_crossing.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_tsplit.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight_old_double.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight_old_single.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trash_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trash_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_D.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_E.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/watertower.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/armchair.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/armchair_pillows.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_double_A.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_double_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_single_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_single_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/book_set.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/book_single.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_medium_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_small_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_medium_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_medium_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_small_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_small_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_A_wood.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_B_wood.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_C.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_desk_A.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_desk_B.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_stool.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_stool_wood.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/couch.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/couch_pillows.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cup.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cup_pencils.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_decorated.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_large_decorated.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/gameconsole_handheld.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/keyboard.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_desk.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_desk_headphones.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_standing.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_table.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/monitor.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mouse.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_large_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_large_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mug_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mug_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_large_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_large_B.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_medium.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_standing_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_standing_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pillow_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pillow_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_oval_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_oval_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_stripes_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_stripes_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_A_big.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_A_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_large_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_small_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_low.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_low_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_medium_long.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/arch.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/arch_gate.gltf|3/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bench.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bench_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_melted.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_thin.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_triple.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_blue_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_blue_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_A.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_A_decorated.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_B.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_B_decorated.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_pink_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_pink_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_purple_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_purple_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candycorn.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/coffin.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/coffin_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/crypt.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence.gltf|1/0/1 |fence_2.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_broken.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_gate.gltf|3/0/1 |fence_gate_2.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar_broken.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_seperate.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_seperate_broken.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt_grave.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_A_destroyed.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravemarker_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravemarker_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravestone.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/haybale.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lantern_hanging.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lantern_standing.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_blue.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_brown.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_green.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_orange.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_pink.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_purple.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/maze_short.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/maze_tall.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_D.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pillar.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pitchfork.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/plaque.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/plaque_candles.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post_lantern.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post_skull.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange_jackolantern.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow_jackolantern.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/ribcage.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/scarecrow.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/shrine.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/shrine_candles.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_both.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_left.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_right.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/skull.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/skull_candle.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tractor.gltf|6/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_large_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wagon.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wagon_hay.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wooden_gate.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wooden_gate_halloween.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/armchair.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/armchair_pillows.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_double_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_double_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_single_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_single_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/book_set.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/book_single.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_medium_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_small_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_medium_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_medium_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_small_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_small_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_A_wood.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_B_wood.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_stool.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_stool_wood.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/couch.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/couch_pillows.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/lamp_standing.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/lamp_table.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_large_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_large_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_standing_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_standing_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pillow_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pillow_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_oval_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_oval_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_stripes_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_stripes_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_A_big.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_A_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_large_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_small_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_low.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_medium_long.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Ammo_Box.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Ammo_Magazine.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Bat.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Bullet.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Can_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Can_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Large_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Large_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_A.gltf|1/0/1 |Scenes/rooms/Room515.tscn, guard.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_A_Decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Dummy_Base.gltf|6/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor_Dirt.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor_Prototype.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Pistol.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Rifle.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Sniper.gltf|3/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Locker.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Locker_Decorated.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small_Decorated_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small_Decorated_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pillar_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pillar_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Beam.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Cube.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Cube_Small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Doorway.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Floor.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Floor_Hole.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Pillar.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half_InnerCorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half_OuterCorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_InnerCorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_OuterCorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Stairs.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Stairs_Half.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Half.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_OpenCorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Short.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Slope.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Window.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium_Decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium_long.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_D.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_E.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_F.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_A_Decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_large_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_large_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Doorway.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Half.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Target.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Window_Closed.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Window_Open.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Weaponrack.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Weaponrack_Decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Workbench.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Workbench_Decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl_dirty.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_stool.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_buns.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_carrots.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_cheese.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_dough.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_ham.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_lettuce.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_lid.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_mushrooms.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_onions.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_pepperoni.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_potatoes.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_steak.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_tomatoes.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/cuttingboard.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/dishrack.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/dishrack_plates.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/door_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/door_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/extractorhood.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_small_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_burger.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_dinner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_chocolate.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_strawberry.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_vanilla.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun_bottom.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun_top.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_cooked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_trash.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_uncooked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot_chopped.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot_pieces.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_chopped.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_grated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_slice.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_dough.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_dough_base.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham_cooked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham_trash.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce_chopped.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce_slice.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom_chopped.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom_pieces.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion_chopped.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion_rings.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni_chopped.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni_slices.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato_chopped.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato_mashed.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_steak.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_steak_pieces.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_sauce.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_slice.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_slices.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_vegetableburger_cooked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_vegetableburger_uncooked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_cheese_plated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_cheese_slice.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_mushroom_plated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_mushroom_slice.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_pepperoni_plated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_pepperoni_slice.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_stew.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_vegetableburger.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_A.gltf|3/0/1 |fridge_a_2.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_A_decorated.gltf|3/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_B.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_cherries.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_cookiesticks.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_decorated_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_decorated_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_chocolate.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_strawberry.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_vanilla.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_waffles.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cherry.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cone.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cone_stacked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_chocolate.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_strawberry.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_vanilla.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_top.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cookiestick.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_machine.gltf|4/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_scoop.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_chocolate.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_strawberry.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_vanilla.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_waffle.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_medium.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/ketchup.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_half.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_half_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_half.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_half_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_backsplash.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_backsplash_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_backsplash.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_backsplash_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_backsplash.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_backsplash_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_backsplash.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_backsplash_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_decorated.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_decorated_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_backsplash.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_backsplash_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_decorated.gltf|1/0/1 |Scenes/rooms/Room515.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_decorated_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink_large_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/knife.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/menu.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/mustard.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/oven.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_006.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/papertowel.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pillar_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pillar_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizza_oven.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_closed.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_open.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_stacked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate_dirty.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_A_stew.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_B_stew.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/rollingpin.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/shelf_papertowel.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/shelf_papertowel_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/spoon.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stew_bowl.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stew_pot.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi_countertop.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_single.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_single_countertop.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_small_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_green.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_red.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_red_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/towelrail.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall.gltf|1/0/1 |guard.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_decorated_styleB.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_doorway.gltf|1/0/1 |Scenes/rooms/Room515.tscn, guard.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_half.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_orderwindow.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_orderwindow_decorated.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_tiles_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_tiles_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed.gltf|1/0/1 |guard.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed_curtains_green.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed_curtains_red.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_open.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_C.gltf|1/0/1 |Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemanet.tscn, basemodule_c_2.tscn|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_D.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_E.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_garage.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A_packed.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A_stacked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B_packed.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B_stacked.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_D.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dome.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/drill_structure.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dropship.gltf|3/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dropship_packed.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/eco_module.gltf|1/0/2 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_base.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/landingpad_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/landingpad_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lights.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_cargo.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_carriage.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_command.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_frame.gltf|7/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rock_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rock_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rocks_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rocks_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_base.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_C.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_solarpanels.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/solarpanel.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_large.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_large_sprinkler.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_small.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck_large.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck_trailer.gltf|5/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/structure_low.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/structure_tall.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_low.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_low_curved.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_mining.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope_inner_corner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope_outer_corner.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_tall.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_tall_curved.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_long_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_long_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_short_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_short_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_straight_A.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_straight_B.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/water_storage.gltf|1/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/windturbine_low.gltf|2/0/1 |—|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/windturbine_tall.gltf|2/0/1 |—|

### .hdr 6

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/sky/belfast_farmhouse_4k.hdr||—|
|Assets/sky/golden_gate_hills_4k.hdr||—|
|Assets/sky/kloofendal_48d_partly_cloudy_puresky_4k.hdr||Scenes/main.tscn|
|Assets/sky/leibstadt_4k.hdr||—|
|Assets/sky/lilienstein_4k.hdr||—|
|Assets/sky/museumplein_4k.hdr||—|

### .jpg 12

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/rooms/crt_tv_0.jpg||—|
|Assets/rooms/crt_tv_3.jpg||—|
|Assets/rooms/crt_tv_6.jpg||—|
|Assets/rooms/moti-wall1.jpg||Scenes/rooms/Room515.tscn|
|Assets/rooms/shiran-dance-room.jpg||Scenes/rooms/ShiranRoom.tscn|
|Assets/rooms/tali.jpg||Scenes/rooms/taliRoom.tscn|
|Assets/rooms/trow/roomB.jpg||Scenes/rooms/games/basketball/basketball.tscn|
|Assets/single/bg.jpg||Scenes/rooms/miriRoom.tscn|
|Assets/single/fight-bg.jpg||Scenes/rooms/games/fight/battle_scene.tscn|
|Assets/single/main-menu-bg.jpg||—|
|Assets/single/map-menu.jpg||Scenes/menu/tab_map.tscn|
|Assets/start/start.jpg||Scenes/rooms/games/catch/catch_game.tscn, Scenes/start.tscn|

### .mp3 9

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/Sounds/catch.mp3||Scenes/rooms/games/catch/catch_game.tscn|
|Assets/Sounds/fatality.mp3||Scripts/Fighter.gd|
|Assets/Sounds/finish-him.mp3||Scripts/Fighter.gd|
|Assets/Sounds/hit.mp3||Scripts/Fighter.gd|
|Assets/Sounds/jump-funny.mp3||Scenes/rooms/games/catch/catch_game.tscn|
|Assets/Sounds/kick.mp3||Scripts/Fighter.gd|
|Assets/Sounds/Midnight Rush.mp3||Scenes/rooms/games/fight/battle_scene.tscn|
|Assets/Sounds/round1-fight.mp3||Scripts/battle_scene.gd|
|Assets/Sounds/scream.mp3||Scripts/Fighter.gd|

### .mtl 294

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/KayKit/obj/base.mtl||—|
|Assets/KayKit/obj/bench.mtl||—|
|Assets/KayKit/obj/box_A.mtl||—|
|Assets/KayKit/obj/box_B.mtl||—|
|Assets/KayKit/obj/building_A.mtl||—|
|Assets/KayKit/obj/building_A_withoutBase.mtl||—|
|Assets/KayKit/obj/building_B.mtl||—|
|Assets/KayKit/obj/building_B_withoutBase.mtl||—|
|Assets/KayKit/obj/building_C.mtl||—|
|Assets/KayKit/obj/building_C_withoutBase.mtl||—|
|Assets/KayKit/obj/building_D.mtl||—|
|Assets/KayKit/obj/building_D_withoutBase.mtl||—|
|Assets/KayKit/obj/building_E.mtl||—|
|Assets/KayKit/obj/building_E_withoutBase.mtl||—|
|Assets/KayKit/obj/building_F.mtl||—|
|Assets/KayKit/obj/building_F_withoutBase.mtl||—|
|Assets/KayKit/obj/building_G.mtl||—|
|Assets/KayKit/obj/building_G_withoutBase.mtl||—|
|Assets/KayKit/obj/building_H.mtl||—|
|Assets/KayKit/obj/building_H_withoutBase.mtl||—|
|Assets/KayKit/obj/bush.mtl||—|
|Assets/KayKit/obj/car_hatchback.mtl||—|
|Assets/KayKit/obj/car_hatchback_wheel_front_left.mtl||—|
|Assets/KayKit/obj/car_hatchback_wheel_front_right.mtl||—|
|Assets/KayKit/obj/car_hatchback_wheel_rear_left.mtl||—|
|Assets/KayKit/obj/car_hatchback_wheel_rear_right.mtl||—|
|Assets/KayKit/obj/car_police.mtl||—|
|Assets/KayKit/obj/car_police_wheel_front_left.mtl||—|
|Assets/KayKit/obj/car_police_wheel_front_right.mtl||—|
|Assets/KayKit/obj/car_police_wheel_rear_left.mtl||—|
|Assets/KayKit/obj/car_police_wheel_rear_right.mtl||—|
|Assets/KayKit/obj/car_sedan.mtl||—|
|Assets/KayKit/obj/car_sedan_wheel_front_left.mtl||—|
|Assets/KayKit/obj/car_sedan_wheel_front_right.mtl||—|
|Assets/KayKit/obj/car_sedan_wheel_rear_left.mtl||—|
|Assets/KayKit/obj/car_sedan_wheel_rear_right.mtl||—|
|Assets/KayKit/obj/car_stationwagon.mtl||—|
|Assets/KayKit/obj/car_stationwagon_wheel_front_left.mtl||—|
|Assets/KayKit/obj/car_stationwagon_wheel_front_right.mtl||—|
|Assets/KayKit/obj/car_stationwagon_wheel_rear_left.mtl||—|
|Assets/KayKit/obj/car_stationwagon_wheel_rear_right.mtl||—|
|Assets/KayKit/obj/car_taxi.mtl||—|
|Assets/KayKit/obj/car_taxi_wheel_front_left.mtl||—|
|Assets/KayKit/obj/car_taxi_wheel_front_right.mtl||—|
|Assets/KayKit/obj/car_taxi_wheel_rear_left.mtl||—|
|Assets/KayKit/obj/car_taxi_wheel_rear_right.mtl||—|
|Assets/KayKit/obj/dumpster.mtl||—|
|Assets/KayKit/obj/firehydrant.mtl||—|
|Assets/KayKit/obj/road_corner.mtl||—|
|Assets/KayKit/obj/road_corner_curved.mtl||—|
|Assets/KayKit/obj/road_junction.mtl||—|
|Assets/KayKit/obj/road_straight.mtl||—|
|Assets/KayKit/obj/road_straight_crossing.mtl||—|
|Assets/KayKit/obj/road_tsplit.mtl||—|
|Assets/KayKit/obj/streetlight.mtl||—|
|Assets/KayKit/obj/trafficlight_A.mtl||—|
|Assets/KayKit/obj/trafficlight_B.mtl||—|
|Assets/KayKit/obj/trafficlight_C.mtl||—|
|Assets/KayKit/obj/trash_A.mtl||—|
|Assets/KayKit/obj/trash_B.mtl||—|
|Assets/KayKit/obj/watertower.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/armchair.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/armchair_pillows.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/bed_double_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/bed_double_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/bed_single_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/bed_single_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/book_set.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/book_single.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cabinet_medium.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cabinet_medium_decorated.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cabinet_small.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cabinet_small_decorated.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cactus_medium_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cactus_medium_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cactus_small_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cactus_small_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_A_wood.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_B_wood.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_C.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_stool.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_stool_wood.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/couch.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/couch_pillows.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/lamp_standing.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/lamp_table.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_large_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_large_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_medium.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_small_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_small_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_small_C.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_standing_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_standing_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pillow_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pillow_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_oval_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_oval_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_rectangle_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_rectangle_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_rectangle_stripes_A.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_rectangle_stripes_B.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_A_big.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_A_small.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_B_large.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_B_large_decorated.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_B_small.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_B_small_decorated.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/table_low.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/table_medium.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/table_medium_long.mtl||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/table_small.mtl||—|
|Assets/kenney/more/OBJ format/bridge.mtl||—|
|Assets/kenney/more/OBJ format/building-archery.mtl||—|
|Assets/kenney/more/OBJ format/building-cabin.mtl||—|
|Assets/kenney/more/OBJ format/building-castle.mtl||—|
|Assets/kenney/more/OBJ format/building-dock.mtl||—|
|Assets/kenney/more/OBJ format/building-farm.mtl||—|
|Assets/kenney/more/OBJ format/building-house.mtl||—|
|Assets/kenney/more/OBJ format/building-market.mtl||—|
|Assets/kenney/more/OBJ format/building-mill.mtl||—|
|Assets/kenney/more/OBJ format/building-mine.mtl||—|
|Assets/kenney/more/OBJ format/building-port.mtl||—|
|Assets/kenney/more/OBJ format/building-sheep.mtl||—|
|Assets/kenney/more/OBJ format/building-smelter.mtl||—|
|Assets/kenney/more/OBJ format/building-tower.mtl||—|
|Assets/kenney/more/OBJ format/building-village.mtl||—|
|Assets/kenney/more/OBJ format/building-wall.mtl||—|
|Assets/kenney/more/OBJ format/building-walls.mtl||—|
|Assets/kenney/more/OBJ format/building-watermill.mtl||—|
|Assets/kenney/more/OBJ format/building-wizard-tower.mtl||—|
|Assets/kenney/more/OBJ format/dirt-lumber.mtl||—|
|Assets/kenney/more/OBJ format/dirt.mtl||—|
|Assets/kenney/more/OBJ format/grass-forest.mtl||—|
|Assets/kenney/more/OBJ format/grass-hill.mtl||—|
|Assets/kenney/more/OBJ format/grass.mtl||—|
|Assets/kenney/more/OBJ format/path-corner-sharp.mtl||—|
|Assets/kenney/more/OBJ format/path-corner.mtl||—|
|Assets/kenney/more/OBJ format/path-crossing.mtl||—|
|Assets/kenney/more/OBJ format/path-end.mtl||—|
|Assets/kenney/more/OBJ format/path-intersectionA.mtl||—|
|Assets/kenney/more/OBJ format/path-intersectionB.mtl||—|
|Assets/kenney/more/OBJ format/path-intersectionC.mtl||—|
|Assets/kenney/more/OBJ format/path-intersectionD.mtl||—|
|Assets/kenney/more/OBJ format/path-intersectionE.mtl||—|
|Assets/kenney/more/OBJ format/path-intersectionF.mtl||—|
|Assets/kenney/more/OBJ format/path-intersectionG.mtl||—|
|Assets/kenney/more/OBJ format/path-intersectionH.mtl||—|
|Assets/kenney/more/OBJ format/path-square-end.mtl||—|
|Assets/kenney/more/OBJ format/path-square.mtl||—|
|Assets/kenney/more/OBJ format/path-start.mtl||—|
|Assets/kenney/more/OBJ format/path-straight.mtl||—|
|Assets/kenney/more/OBJ format/river-corner-sharp.mtl||—|
|Assets/kenney/more/OBJ format/river-corner.mtl||—|
|Assets/kenney/more/OBJ format/river-crossing.mtl||—|
|Assets/kenney/more/OBJ format/river-end.mtl||—|
|Assets/kenney/more/OBJ format/river-intersectionA.mtl||—|
|Assets/kenney/more/OBJ format/river-intersectionB.mtl||—|
|Assets/kenney/more/OBJ format/river-intersectionC.mtl||—|
|Assets/kenney/more/OBJ format/river-intersectionD.mtl||—|
|Assets/kenney/more/OBJ format/river-intersectionE.mtl||—|
|Assets/kenney/more/OBJ format/river-intersectionF.mtl||—|
|Assets/kenney/more/OBJ format/river-intersectionG.mtl||—|
|Assets/kenney/more/OBJ format/river-intersectionH.mtl||—|
|Assets/kenney/more/OBJ format/river-start.mtl||—|
|Assets/kenney/more/OBJ format/river-straight.mtl||—|
|Assets/kenney/more/OBJ format/sand-desert.mtl||—|
|Assets/kenney/more/OBJ format/sand-rocks.mtl||—|
|Assets/kenney/more/OBJ format/sand.mtl||—|
|Assets/kenney/more/OBJ format/stone-hill.mtl||—|
|Assets/kenney/more/OBJ format/stone-mountain.mtl||—|
|Assets/kenney/more/OBJ format/stone-rocks.mtl||—|
|Assets/kenney/more/OBJ format/stone.mtl||—|
|Assets/kenney/more/OBJ format/unit-house.mtl||—|
|Assets/kenney/more/OBJ format/unit-mansion.mtl||—|
|Assets/kenney/more/OBJ format/unit-mill.mtl||—|
|Assets/kenney/more/OBJ format/unit-ship-large.mtl||—|
|Assets/kenney/more/OBJ format/unit-ship.mtl||—|
|Assets/kenney/more/OBJ format/unit-tower.mtl||—|
|Assets/kenney/more/OBJ format/unit-tree.mtl||—|
|Assets/kenney/more/OBJ format/unit-wall-tower.mtl||—|
|Assets/kenney/more/OBJ format/water-island.mtl||—|
|Assets/kenney/more/OBJ format/water-rocks.mtl||—|
|Assets/kenney/more/OBJ format/water.mtl||—|
|Assets/kenney/OBJ format/building-block.mtl||—|
|Assets/kenney/OBJ format/building-corner-bottom.mtl||—|
|Assets/kenney/OBJ format/building-corner-top.mtl||—|
|Assets/kenney/OBJ format/building-corner-window-middle.mtl||—|
|Assets/kenney/OBJ format/building-corner-window-narrow.mtl||—|
|Assets/kenney/OBJ format/building-corner-window-sill.mtl||—|
|Assets/kenney/OBJ format/building-corner-window-top-round.mtl||—|
|Assets/kenney/OBJ format/building-corner-window-top-square.mtl||—|
|Assets/kenney/OBJ format/building-corner-window.mtl||—|
|Assets/kenney/OBJ format/building-corner.mtl||—|
|Assets/kenney/OBJ format/building-door-window-narrow.mtl||—|
|Assets/kenney/OBJ format/building-door-window.mtl||—|
|Assets/kenney/OBJ format/building-door.mtl||—|
|Assets/kenney/OBJ format/building-edges-door.mtl||—|
|Assets/kenney/OBJ format/building-sample-house-a.mtl||—|
|Assets/kenney/OBJ format/building-sample-house-b.mtl||—|
|Assets/kenney/OBJ format/building-sample-house-c.mtl||—|
|Assets/kenney/OBJ format/building-sample-tower-a.mtl||—|
|Assets/kenney/OBJ format/building-sample-tower-b.mtl||—|
|Assets/kenney/OBJ format/building-sample-tower-c.mtl||—|
|Assets/kenney/OBJ format/building-sample-tower-d.mtl||—|
|Assets/kenney/OBJ format/building-steps-narrow-windows-round.mtl||—|
|Assets/kenney/OBJ format/building-steps-narrow-windows.mtl||—|
|Assets/kenney/OBJ format/building-steps-narrow.mtl||—|
|Assets/kenney/OBJ format/building-steps-wide.mtl||—|
|Assets/kenney/OBJ format/building-window-awnings.mtl||—|
|Assets/kenney/OBJ format/building-window-balcony.mtl||—|
|Assets/kenney/OBJ format/building-window-door-window-round.mtl||—|
|Assets/kenney/OBJ format/building-window-door-window.mtl||—|
|Assets/kenney/OBJ format/building-window-large-left.mtl||—|
|Assets/kenney/OBJ format/building-window-large-middle.mtl||—|
|Assets/kenney/OBJ format/building-window-large-right.mtl||—|
|Assets/kenney/OBJ format/building-window-large.mtl||—|
|Assets/kenney/OBJ format/building-window-left-sill.mtl||—|
|Assets/kenney/OBJ format/building-window-left.mtl||—|
|Assets/kenney/OBJ format/building-window-right-sill.mtl||—|
|Assets/kenney/OBJ format/building-window-right.mtl||—|
|Assets/kenney/OBJ format/building-window-sill.mtl||—|
|Assets/kenney/OBJ format/building-window-wide-sill.mtl||—|
|Assets/kenney/OBJ format/building-window-wide.mtl||—|
|Assets/kenney/OBJ format/building-window.mtl||—|
|Assets/kenney/OBJ format/building-windows-high-middle.mtl||—|
|Assets/kenney/OBJ format/building-windows-high-top-round.mtl||—|
|Assets/kenney/OBJ format/building-windows-high-top-square.mtl||—|
|Assets/kenney/OBJ format/building-windows-round.mtl||—|
|Assets/kenney/OBJ format/building-windows-sills-round.mtl||—|
|Assets/kenney/OBJ format/building-windows-sills.mtl||—|
|Assets/kenney/OBJ format/building-windows.mtl||—|
|Assets/kenney/OBJ format/detail-ac-a.mtl||—|
|Assets/kenney/OBJ format/detail-ac-b.mtl||—|
|Assets/kenney/OBJ format/door-brown-glass.mtl||—|
|Assets/kenney/OBJ format/door-brown-window.mtl||—|
|Assets/kenney/OBJ format/door-brown.mtl||—|
|Assets/kenney/OBJ format/door-white-glass.mtl||—|
|Assets/kenney/OBJ format/door-white-window.mtl||—|
|Assets/kenney/OBJ format/door-white.mtl||—|
|Assets/kenney/OBJ format/roof-flat-awning-a.mtl||—|
|Assets/kenney/OBJ format/roof-flat-awning-b.mtl||—|
|Assets/kenney/OBJ format/roof-flat-awning-c.mtl||—|
|Assets/kenney/OBJ format/roof-flat-border-center-corner.mtl||—|
|Assets/kenney/OBJ format/roof-flat-border-center.mtl||—|
|Assets/kenney/OBJ format/roof-flat-border-corner-slanted-passage.mtl||—|
|Assets/kenney/OBJ format/roof-flat-border-corner-slanted.mtl||—|
|Assets/kenney/OBJ format/roof-flat-border-corner.mtl||—|
|Assets/kenney/OBJ format/roof-flat-border-end.mtl||—|
|Assets/kenney/OBJ format/roof-flat-border-side.mtl||—|
|Assets/kenney/OBJ format/roof-flat-border-straight.mtl||—|
|Assets/kenney/OBJ format/roof-flat-center.mtl||—|
|Assets/kenney/OBJ format/roof-flat-corner-high.mtl||—|
|Assets/kenney/OBJ format/roof-flat-corner.mtl||—|
|Assets/kenney/OBJ format/roof-flat-detail-a.mtl||—|
|Assets/kenney/OBJ format/roof-flat-detail-b.mtl||—|
|Assets/kenney/OBJ format/roof-flat-detail-c.mtl||—|
|Assets/kenney/OBJ format/roof-flat-detail-d.mtl||—|
|Assets/kenney/OBJ format/roof-flat-top.mtl||—|
|Assets/kenney/OBJ format/roof-gable-corner.mtl||—|
|Assets/kenney/OBJ format/roof-gable-end.mtl||—|
|Assets/kenney/OBJ format/roof-gable.mtl||—|
|Assets/kenney/OBJ format/roof-slanted-corner-a.mtl||—|
|Assets/kenney/OBJ format/roof-slanted-corner-b.mtl||—|
|Assets/kenney/OBJ format/roof-slanted-corner-c.mtl||—|
|Assets/kenney/OBJ format/roof-slanted-corner-inner.mtl||—|
|Assets/kenney/OBJ format/roof-slanted-detail.mtl||—|
|Assets/kenney/OBJ format/roof-slanted-flat.mtl||—|
|Assets/kenney/OBJ format/roof-slanted-window.mtl||—|
|Assets/kenney/OBJ format/roof-slanted.mtl||—|
|Assets/kenney/OBJ format/window-brown-detailed.mtl||—|
|Assets/kenney/OBJ format/window-brown-large.mtl||—|
|Assets/kenney/OBJ format/window-brown-narrow.mtl||—|
|Assets/kenney/OBJ format/window-brown-round-low.mtl||—|
|Assets/kenney/OBJ format/window-brown-round-middle.mtl||—|
|Assets/kenney/OBJ format/window-brown-round-narrow.mtl||—|
|Assets/kenney/OBJ format/window-brown-round-top.mtl||—|
|Assets/kenney/OBJ format/window-brown-round-wide.mtl||—|
|Assets/kenney/OBJ format/window-brown-tall.mtl||—|
|Assets/kenney/OBJ format/window-brown-wide.mtl||—|
|Assets/kenney/OBJ format/window-brown.mtl||—|
|Assets/kenney/OBJ format/window-white-detailed.mtl||—|
|Assets/kenney/OBJ format/window-white-large.mtl||—|
|Assets/kenney/OBJ format/window-white-narrow.mtl||—|
|Assets/kenney/OBJ format/window-white-round-low.mtl||—|
|Assets/kenney/OBJ format/window-white-round-middle.mtl||—|
|Assets/kenney/OBJ format/window-white-round-narrow.mtl||—|
|Assets/kenney/OBJ format/window-white-round-top.mtl||—|
|Assets/kenney/OBJ format/window-white-round-wide.mtl||—|
|Assets/kenney/OBJ format/window-white-tall.mtl||—|
|Assets/kenney/OBJ format/window-white-wide.mtl||—|
|Assets/kenney/OBJ format/window-white.mtl||—|

### .obj 294

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/KayKit/obj/base.obj||—|
|Assets/KayKit/obj/bench.obj||—|
|Assets/KayKit/obj/box_A.obj||—|
|Assets/KayKit/obj/box_B.obj||—|
|Assets/KayKit/obj/building_A.obj||—|
|Assets/KayKit/obj/building_A_withoutBase.obj||—|
|Assets/KayKit/obj/building_B.obj||—|
|Assets/KayKit/obj/building_B_withoutBase.obj||—|
|Assets/KayKit/obj/building_C.obj||—|
|Assets/KayKit/obj/building_C_withoutBase.obj||—|
|Assets/KayKit/obj/building_D.obj||—|
|Assets/KayKit/obj/building_D_withoutBase.obj||—|
|Assets/KayKit/obj/building_E.obj||—|
|Assets/KayKit/obj/building_E_withoutBase.obj||—|
|Assets/KayKit/obj/building_F.obj||—|
|Assets/KayKit/obj/building_F_withoutBase.obj||—|
|Assets/KayKit/obj/building_G.obj||—|
|Assets/KayKit/obj/building_G_withoutBase.obj||—|
|Assets/KayKit/obj/building_H.obj||—|
|Assets/KayKit/obj/building_H_withoutBase.obj||—|
|Assets/KayKit/obj/bush.obj||—|
|Assets/KayKit/obj/car_hatchback.obj||—|
|Assets/KayKit/obj/car_hatchback_wheel_front_left.obj||—|
|Assets/KayKit/obj/car_hatchback_wheel_front_right.obj||—|
|Assets/KayKit/obj/car_hatchback_wheel_rear_left.obj||—|
|Assets/KayKit/obj/car_hatchback_wheel_rear_right.obj||—|
|Assets/KayKit/obj/car_police.obj||—|
|Assets/KayKit/obj/car_police_wheel_front_left.obj||—|
|Assets/KayKit/obj/car_police_wheel_front_right.obj||—|
|Assets/KayKit/obj/car_police_wheel_rear_left.obj||—|
|Assets/KayKit/obj/car_police_wheel_rear_right.obj||—|
|Assets/KayKit/obj/car_sedan.obj||—|
|Assets/KayKit/obj/car_sedan_wheel_front_left.obj||—|
|Assets/KayKit/obj/car_sedan_wheel_front_right.obj||—|
|Assets/KayKit/obj/car_sedan_wheel_rear_left.obj||—|
|Assets/KayKit/obj/car_sedan_wheel_rear_right.obj||—|
|Assets/KayKit/obj/car_stationwagon.obj||—|
|Assets/KayKit/obj/car_stationwagon_wheel_front_left.obj||—|
|Assets/KayKit/obj/car_stationwagon_wheel_front_right.obj||—|
|Assets/KayKit/obj/car_stationwagon_wheel_rear_left.obj||—|
|Assets/KayKit/obj/car_stationwagon_wheel_rear_right.obj||—|
|Assets/KayKit/obj/car_taxi.obj||—|
|Assets/KayKit/obj/car_taxi_wheel_front_left.obj||—|
|Assets/KayKit/obj/car_taxi_wheel_front_right.obj||—|
|Assets/KayKit/obj/car_taxi_wheel_rear_left.obj||—|
|Assets/KayKit/obj/car_taxi_wheel_rear_right.obj||—|
|Assets/KayKit/obj/dumpster.obj||—|
|Assets/KayKit/obj/firehydrant.obj||—|
|Assets/KayKit/obj/road_corner.obj||—|
|Assets/KayKit/obj/road_corner_curved.obj||—|
|Assets/KayKit/obj/road_junction.obj||—|
|Assets/KayKit/obj/road_straight.obj||—|
|Assets/KayKit/obj/road_straight_crossing.obj||—|
|Assets/KayKit/obj/road_tsplit.obj||—|
|Assets/KayKit/obj/streetlight.obj||—|
|Assets/KayKit/obj/trafficlight_A.obj||—|
|Assets/KayKit/obj/trafficlight_B.obj||—|
|Assets/KayKit/obj/trafficlight_C.obj||—|
|Assets/KayKit/obj/trash_A.obj||—|
|Assets/KayKit/obj/trash_B.obj||—|
|Assets/KayKit/obj/watertower.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/armchair.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/armchair_pillows.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/bed_double_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/bed_double_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/bed_single_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/bed_single_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/book_set.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/book_single.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cabinet_medium.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cabinet_medium_decorated.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cabinet_small.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cabinet_small_decorated.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cactus_medium_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cactus_medium_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cactus_small_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/cactus_small_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_A_wood.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_B_wood.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_C.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_stool.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/chair_stool_wood.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/couch.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/couch_pillows.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/lamp_standing.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/lamp_table.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_large_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_large_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_medium.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_small_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_small_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_small_C.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_standing_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pictureframe_standing_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pillow_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/pillow_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_oval_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_oval_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_rectangle_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_rectangle_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_rectangle_stripes_A.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/rug_rectangle_stripes_B.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_A_big.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_A_small.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_B_large.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_B_large_decorated.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_B_small.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/shelf_B_small_decorated.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/table_low.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/table_medium.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/table_medium_long.obj||—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/table_small.obj||—|
|Assets/kenney/more/OBJ format/bridge.obj||—|
|Assets/kenney/more/OBJ format/building-archery.obj||—|
|Assets/kenney/more/OBJ format/building-cabin.obj||—|
|Assets/kenney/more/OBJ format/building-castle.obj||—|
|Assets/kenney/more/OBJ format/building-dock.obj||—|
|Assets/kenney/more/OBJ format/building-farm.obj||—|
|Assets/kenney/more/OBJ format/building-house.obj||—|
|Assets/kenney/more/OBJ format/building-market.obj||—|
|Assets/kenney/more/OBJ format/building-mill.obj||—|
|Assets/kenney/more/OBJ format/building-mine.obj||—|
|Assets/kenney/more/OBJ format/building-port.obj||—|
|Assets/kenney/more/OBJ format/building-sheep.obj||—|
|Assets/kenney/more/OBJ format/building-smelter.obj||—|
|Assets/kenney/more/OBJ format/building-tower.obj||—|
|Assets/kenney/more/OBJ format/building-village.obj||—|
|Assets/kenney/more/OBJ format/building-wall.obj||—|
|Assets/kenney/more/OBJ format/building-walls.obj||—|
|Assets/kenney/more/OBJ format/building-watermill.obj||—|
|Assets/kenney/more/OBJ format/building-wizard-tower.obj||—|
|Assets/kenney/more/OBJ format/dirt-lumber.obj||—|
|Assets/kenney/more/OBJ format/dirt.obj||—|
|Assets/kenney/more/OBJ format/grass-forest.obj||—|
|Assets/kenney/more/OBJ format/grass-hill.obj||—|
|Assets/kenney/more/OBJ format/grass.obj||—|
|Assets/kenney/more/OBJ format/path-corner-sharp.obj||—|
|Assets/kenney/more/OBJ format/path-corner.obj||—|
|Assets/kenney/more/OBJ format/path-crossing.obj||—|
|Assets/kenney/more/OBJ format/path-end.obj||—|
|Assets/kenney/more/OBJ format/path-intersectionA.obj||—|
|Assets/kenney/more/OBJ format/path-intersectionB.obj||—|
|Assets/kenney/more/OBJ format/path-intersectionC.obj||—|
|Assets/kenney/more/OBJ format/path-intersectionD.obj||—|
|Assets/kenney/more/OBJ format/path-intersectionE.obj||—|
|Assets/kenney/more/OBJ format/path-intersectionF.obj||—|
|Assets/kenney/more/OBJ format/path-intersectionG.obj||—|
|Assets/kenney/more/OBJ format/path-intersectionH.obj||—|
|Assets/kenney/more/OBJ format/path-square-end.obj||—|
|Assets/kenney/more/OBJ format/path-square.obj||—|
|Assets/kenney/more/OBJ format/path-start.obj||—|
|Assets/kenney/more/OBJ format/path-straight.obj||—|
|Assets/kenney/more/OBJ format/river-corner-sharp.obj||—|
|Assets/kenney/more/OBJ format/river-corner.obj||—|
|Assets/kenney/more/OBJ format/river-crossing.obj||—|
|Assets/kenney/more/OBJ format/river-end.obj||—|
|Assets/kenney/more/OBJ format/river-intersectionA.obj||—|
|Assets/kenney/more/OBJ format/river-intersectionB.obj||—|
|Assets/kenney/more/OBJ format/river-intersectionC.obj||—|
|Assets/kenney/more/OBJ format/river-intersectionD.obj||—|
|Assets/kenney/more/OBJ format/river-intersectionE.obj||—|
|Assets/kenney/more/OBJ format/river-intersectionF.obj||—|
|Assets/kenney/more/OBJ format/river-intersectionG.obj||—|
|Assets/kenney/more/OBJ format/river-intersectionH.obj||—|
|Assets/kenney/more/OBJ format/river-start.obj||—|
|Assets/kenney/more/OBJ format/river-straight.obj||—|
|Assets/kenney/more/OBJ format/sand-desert.obj||—|
|Assets/kenney/more/OBJ format/sand-rocks.obj||—|
|Assets/kenney/more/OBJ format/sand.obj||—|
|Assets/kenney/more/OBJ format/stone-hill.obj||—|
|Assets/kenney/more/OBJ format/stone-mountain.obj||—|
|Assets/kenney/more/OBJ format/stone-rocks.obj||—|
|Assets/kenney/more/OBJ format/stone.obj||—|
|Assets/kenney/more/OBJ format/unit-house.obj||—|
|Assets/kenney/more/OBJ format/unit-mansion.obj||—|
|Assets/kenney/more/OBJ format/unit-mill.obj||—|
|Assets/kenney/more/OBJ format/unit-ship-large.obj||—|
|Assets/kenney/more/OBJ format/unit-ship.obj||—|
|Assets/kenney/more/OBJ format/unit-tower.obj||—|
|Assets/kenney/more/OBJ format/unit-tree.obj||—|
|Assets/kenney/more/OBJ format/unit-wall-tower.obj||—|
|Assets/kenney/more/OBJ format/water-island.obj||—|
|Assets/kenney/more/OBJ format/water-rocks.obj||—|
|Assets/kenney/more/OBJ format/water.obj||—|
|Assets/kenney/OBJ format/building-block.obj||—|
|Assets/kenney/OBJ format/building-corner-bottom.obj||—|
|Assets/kenney/OBJ format/building-corner-top.obj||—|
|Assets/kenney/OBJ format/building-corner-window-middle.obj||—|
|Assets/kenney/OBJ format/building-corner-window-narrow.obj||—|
|Assets/kenney/OBJ format/building-corner-window-sill.obj||—|
|Assets/kenney/OBJ format/building-corner-window-top-round.obj||—|
|Assets/kenney/OBJ format/building-corner-window-top-square.obj||—|
|Assets/kenney/OBJ format/building-corner-window.obj||—|
|Assets/kenney/OBJ format/building-corner.obj||—|
|Assets/kenney/OBJ format/building-door-window-narrow.obj||—|
|Assets/kenney/OBJ format/building-door-window.obj||—|
|Assets/kenney/OBJ format/building-door.obj||—|
|Assets/kenney/OBJ format/building-edges-door.obj||—|
|Assets/kenney/OBJ format/building-sample-house-a.obj||—|
|Assets/kenney/OBJ format/building-sample-house-b.obj||—|
|Assets/kenney/OBJ format/building-sample-house-c.obj||—|
|Assets/kenney/OBJ format/building-sample-tower-a.obj||—|
|Assets/kenney/OBJ format/building-sample-tower-b.obj||—|
|Assets/kenney/OBJ format/building-sample-tower-c.obj||—|
|Assets/kenney/OBJ format/building-sample-tower-d.obj||—|
|Assets/kenney/OBJ format/building-steps-narrow-windows-round.obj||—|
|Assets/kenney/OBJ format/building-steps-narrow-windows.obj||—|
|Assets/kenney/OBJ format/building-steps-narrow.obj||—|
|Assets/kenney/OBJ format/building-steps-wide.obj||—|
|Assets/kenney/OBJ format/building-window-awnings.obj||—|
|Assets/kenney/OBJ format/building-window-balcony.obj||—|
|Assets/kenney/OBJ format/building-window-door-window-round.obj||—|
|Assets/kenney/OBJ format/building-window-door-window.obj||—|
|Assets/kenney/OBJ format/building-window-large-left.obj||—|
|Assets/kenney/OBJ format/building-window-large-middle.obj||—|
|Assets/kenney/OBJ format/building-window-large-right.obj||—|
|Assets/kenney/OBJ format/building-window-large.obj||—|
|Assets/kenney/OBJ format/building-window-left-sill.obj||—|
|Assets/kenney/OBJ format/building-window-left.obj||—|
|Assets/kenney/OBJ format/building-window-right-sill.obj||—|
|Assets/kenney/OBJ format/building-window-right.obj||—|
|Assets/kenney/OBJ format/building-window-sill.obj||—|
|Assets/kenney/OBJ format/building-window-wide-sill.obj||—|
|Assets/kenney/OBJ format/building-window-wide.obj||—|
|Assets/kenney/OBJ format/building-window.obj||—|
|Assets/kenney/OBJ format/building-windows-high-middle.obj||—|
|Assets/kenney/OBJ format/building-windows-high-top-round.obj||—|
|Assets/kenney/OBJ format/building-windows-high-top-square.obj||—|
|Assets/kenney/OBJ format/building-windows-round.obj||—|
|Assets/kenney/OBJ format/building-windows-sills-round.obj||—|
|Assets/kenney/OBJ format/building-windows-sills.obj||—|
|Assets/kenney/OBJ format/building-windows.obj||—|
|Assets/kenney/OBJ format/detail-ac-a.obj||—|
|Assets/kenney/OBJ format/detail-ac-b.obj||—|
|Assets/kenney/OBJ format/door-brown-glass.obj||—|
|Assets/kenney/OBJ format/door-brown-window.obj||—|
|Assets/kenney/OBJ format/door-brown.obj||—|
|Assets/kenney/OBJ format/door-white-glass.obj||—|
|Assets/kenney/OBJ format/door-white-window.obj||—|
|Assets/kenney/OBJ format/door-white.obj||—|
|Assets/kenney/OBJ format/roof-flat-awning-a.obj||—|
|Assets/kenney/OBJ format/roof-flat-awning-b.obj||—|
|Assets/kenney/OBJ format/roof-flat-awning-c.obj||—|
|Assets/kenney/OBJ format/roof-flat-border-center-corner.obj||—|
|Assets/kenney/OBJ format/roof-flat-border-center.obj||—|
|Assets/kenney/OBJ format/roof-flat-border-corner-slanted-passage.obj||—|
|Assets/kenney/OBJ format/roof-flat-border-corner-slanted.obj||—|
|Assets/kenney/OBJ format/roof-flat-border-corner.obj||—|
|Assets/kenney/OBJ format/roof-flat-border-end.obj||—|
|Assets/kenney/OBJ format/roof-flat-border-side.obj||—|
|Assets/kenney/OBJ format/roof-flat-border-straight.obj||—|
|Assets/kenney/OBJ format/roof-flat-center.obj||—|
|Assets/kenney/OBJ format/roof-flat-corner-high.obj||—|
|Assets/kenney/OBJ format/roof-flat-corner.obj||—|
|Assets/kenney/OBJ format/roof-flat-detail-a.obj||—|
|Assets/kenney/OBJ format/roof-flat-detail-b.obj||—|
|Assets/kenney/OBJ format/roof-flat-detail-c.obj||—|
|Assets/kenney/OBJ format/roof-flat-detail-d.obj||—|
|Assets/kenney/OBJ format/roof-flat-top.obj||—|
|Assets/kenney/OBJ format/roof-gable-corner.obj||—|
|Assets/kenney/OBJ format/roof-gable-end.obj||—|
|Assets/kenney/OBJ format/roof-gable.obj||—|
|Assets/kenney/OBJ format/roof-slanted-corner-a.obj||—|
|Assets/kenney/OBJ format/roof-slanted-corner-b.obj||—|
|Assets/kenney/OBJ format/roof-slanted-corner-c.obj||—|
|Assets/kenney/OBJ format/roof-slanted-corner-inner.obj||—|
|Assets/kenney/OBJ format/roof-slanted-detail.obj||—|
|Assets/kenney/OBJ format/roof-slanted-flat.obj||—|
|Assets/kenney/OBJ format/roof-slanted-window.obj||—|
|Assets/kenney/OBJ format/roof-slanted.obj||—|
|Assets/kenney/OBJ format/window-brown-detailed.obj||—|
|Assets/kenney/OBJ format/window-brown-large.obj||—|
|Assets/kenney/OBJ format/window-brown-narrow.obj||—|
|Assets/kenney/OBJ format/window-brown-round-low.obj||—|
|Assets/kenney/OBJ format/window-brown-round-middle.obj||—|
|Assets/kenney/OBJ format/window-brown-round-narrow.obj||—|
|Assets/kenney/OBJ format/window-brown-round-top.obj||—|
|Assets/kenney/OBJ format/window-brown-round-wide.obj||—|
|Assets/kenney/OBJ format/window-brown-tall.obj||—|
|Assets/kenney/OBJ format/window-brown-wide.obj||—|
|Assets/kenney/OBJ format/window-brown.obj||—|
|Assets/kenney/OBJ format/window-white-detailed.obj||—|
|Assets/kenney/OBJ format/window-white-large.obj||—|
|Assets/kenney/OBJ format/window-white-narrow.obj||—|
|Assets/kenney/OBJ format/window-white-round-low.obj||—|
|Assets/kenney/OBJ format/window-white-round-middle.obj||—|
|Assets/kenney/OBJ format/window-white-round-narrow.obj||—|
|Assets/kenney/OBJ format/window-white-round-top.obj||—|
|Assets/kenney/OBJ format/window-white-round-wide.obj||—|
|Assets/kenney/OBJ format/window-white-tall.obj||—|
|Assets/kenney/OBJ format/window-white-wide.obj||—|
|Assets/kenney/OBJ format/window-white.obj||—|

### .ogg 1

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/video/intro2.ogg||Scenes/introMovie.tscn|

### .otf 45

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/fonts/SN_aderet.otf||—|
|Assets/fonts/SN_agan_haayalot.otf||—|
|Assets/fonts/SN_ale_zait.otf||—|
|Assets/fonts/SN_armonot.otf||—|
|Assets/fonts/SN_arnav.otf||—|
|Assets/fonts/SN_artik.otf||—|
|Assets/fonts/SN_asirim.otf||—|
|Assets/fonts/SN_avigdor.otf||—|
|Assets/fonts/Sn_azura Regular.otf||—|
|Assets/fonts/SN_balon.otf||—|
|Assets/fonts/SN_buot.otf||—|
|Assets/fonts/SN_free_hand.otf||—|
|Assets/fonts/SN_futball Regular.otf||—|
|Assets/fonts/SN_futball-bold Regular.otf||—|
|Assets/fonts/SN_futball-narrow.otf||—|
|Assets/fonts/SN_galim.otf||—|
|Assets/fonts/SN_girim.otf||—|
|Assets/fonts/SN_girim_light.otf||—|
|Assets/fonts/SN_hamaarav.otf||—|
|Assets/fonts/SN_hamaarav_Bold.otf||—|
|Assets/fonts/SN_hamoodi.otf||—|
|Assets/fonts/SN_haravot.otf||—|
|Assets/fonts/SN_kafebar.otf||—|
|Assets/fonts/SN_kayits.otf||—|
|Assets/fonts/SN_machogim.otf||—|
|Assets/fonts/SN_madaan_meshuga.otf||—|
|Assets/fonts/SN_mango.otf||—|
|Assets/fonts/SN_Marker.otf||—|
|Assets/fonts/SN_mavoch.otf||—|
|Assets/fonts/SN_mayan.otf||—|
|Assets/fonts/SN_mekurzelet.otf||—|
|Assets/fonts/SN_michol.otf||—|
|Assets/fonts/SN_odelya.otf||—|
|Assets/fonts/SN_omanut.otf||—|
|Assets/fonts/SN_oniya.otf||—|
|Assets/fonts/SN_rakefet.otf||—|
|Assets/fonts/SN_sfinot.otf||—|
|Assets/fonts/SN_shamenchik.otf||—|
|Assets/fonts/SN_sheleg.otf||—|
|Assets/fonts/SN_shoshanim.otf||Scenes/start.tscn|
|Assets/fonts/SN_Sian.otf||—|
|Assets/fonts/SN_tuganim.otf||—|
|Assets/fonts/SN_tushtushim.otf||—|
|Assets/fonts/SN_udik.otf||—|
|Assets/fonts/SN_yasmin.otf||—|

### .png 134

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/Character_selection/bg.png|1536×1024|Scenes/character_selection2.tscn, character_selection.tscn|
|Assets/Character_selection/ChatGPT Image Apr 7, 2025, 08_30_58 PM.png|1536×1024|—|
|Assets/Character_selection/label_cover.png|462×303|Scenes/character_selection2.tscn|
|Assets/Character_selection/matos1.png|576×1023|Scenes/character_selection2.tscn|
|Assets/Character_selection/matos2.png|576×1023|Scenes/character_selection2.tscn|
|Assets/Character_selection/matos3.png|576×1023|Scenes/character_selection2.tscn|
|Assets/Character_selection/poti1.png|576×1023|Scenes/character_selection2.tscn|
|Assets/Character_selection/poti2.png|576×1023|Scenes/character_selection2.tscn|
|Assets/Character_selection/poti3.png|576×1023|Scenes/character_selection2.tscn|
|Assets/Character_selection/tziki1.png|576×1023|Scenes/character_selection2.tscn|
|Assets/Character_selection/tziki2.png|576×1023|Scenes/character_selection2.tscn|
|Assets/Character_selection/tziki3.png|576×1023|Scenes/character_selection2.tscn|
|Assets/characters/animation/matos/matos-ready_texture_pbr_v128.png|4096×4096|—|
|Assets/characters/animation/matos/matos-ready_texture_pbr_v128_metallic-texture_pbr_v128_roughness.png|4096×4096|—|
|Assets/characters/animation/matos/matos-ready_texture_pbr_v128_normal.png|4096×4096|—|
|Assets/characters/animation/poti/poti-ready_texture_pbr_v128.png|4096×4096|—|
|Assets/characters/animation/poti/poti-ready_texture_pbr_v128_metallic-texture_pbr_v128_roughness.png|4096×4096|—|
|Assets/characters/animation/poti/poti-ready_texture_pbr_v128_normal.png|4096×4096|—|
|Assets/characters/animation/tziki/tziki-ready_texture_pbr_v128.png|4096×4096|—|
|Assets/characters/animation/tziki/tziki-ready_texture_pbr_v128_metallic-texture_pbr_v128_roughness.png|4096×4096|—|
|Assets/characters/animation/tziki/tziki-ready_texture_pbr_v128_normal.png|4096×4096|—|
|Assets/characters/loti.png|828×1611|—|
|Assets/characters/matosi-mini-game.png|202×358|—|
|Assets/characters/meirav.png|892×1577|—|
|Assets/characters/miki1.png|1024×1536|—|
|Assets/characters/miki2.png|1024×1536|Scenes/rooms/ShiranRoom.tscn|
|Assets/characters/mini-game/fighter_matos.png|1000×1855|—|
|Assets/characters/mini-game/fighter_poti.png|1000×1855|—|
|Assets/characters/mini-game/fighter_tziki.png|1000×1855|—|
|Assets/characters/mini-game/matos-jumpi-mini-game.png|250×358|—|
|Assets/characters/mini-game/matos-mini-game.png|250×358|—|
|Assets/characters/mini-game/matos-trow.png|890×905|—|
|Assets/characters/mini-game/poti-jumpi-mini-game.png|183×358|—|
|Assets/characters/mini-game/poti-mini-game.png|183×358|—|
|Assets/characters/mini-game/poti-trow.png|890×905|—|
|Assets/characters/mini-game/tziki-jumpi-mini-game.png|250×358|—|
|Assets/characters/mini-game/tziki-mini-game.png|250×358|—|
|Assets/characters/mini-game/tziki-trow.png|890×905|—|
|Assets/characters/miran.png|627×1536|Scenes/rooms/ShiranRoom.tscn|
|Assets/characters/podol.png|614×1600|Scenes/rooms/miriRoom.tscn|
|Assets/characters/poti-mini-game.png|202×358|Scenes/rooms/games/catch/catch_game.tscn|
|Assets/characters/tali.png|880×1550|Scenes/rooms/taliRoom.tscn|
|Assets/characters/tav.png|1024×1536|—|
|Assets/characters/tav2.png|1024×1536|Scenes/rooms/taliRoom.tscn|
|Assets/characters/tziki-mini-game.png|202×358|—|
|Assets/hud/matos_eng_hud.png|350×113|—|
|Assets/hud/matos_hud.png|350×113|—|
|Assets/hud/poti_eng_hud.png|350×113|—|
|Assets/hud/poti_hud.png|350×113|—|
|Assets/hud/tziki_eng_hud.png|350×113|—|
|Assets/hud/tziki_hud.png|350×113|—|
|Assets/items/ashtray-game-asset.png|213×150|—|
|Assets/items/bang-game-asset.png|150×150|—|
|Assets/items/bottle-game-asset.png|151×150|—|
|Assets/items/pin1-game-asset.png|200×150|—|
|Assets/items/rizla-game-asset.png|238×150|—|
|Assets/KayKit/fbx/citybits_texture.png|1024×1024|—|
|Assets/KayKit/fbx (unity)/citybits_texture.png|1024×1024|—|
|Assets/KayKit/gltf/citybits_texture.png|1024×1024|Assets/KayKit/gltf/base.gltf, Assets/KayKit/gltf/bench.gltf, Assets/KayKit/gltf/box_A.gltf, Assets/KayKit/gltf/box_B.gltf, Assets/KayKit/gltf/building_A.gltf, Assets/KayKit/gltf/building_A_withoutBase.gltf, Assets/KayKit/gltf/building_B.gltf, Assets/KayKit/gltf/building_B_withoutBase.gltf, Assets/KayKit/gltf/building_C.gltf, Assets/KayKit/gltf/building_C_withoutBase.gltf, Assets/KayKit/gltf/building_D.gltf, Assets/KayKit/gltf/building_D_withoutBase.gltf, Assets/KayKit/gltf/building_E.gltf, Assets/KayKit/gltf/building_E_withoutBase.gltf, Assets/KayKit/gltf/building_F.gltf, Assets/KayKit/gltf/building_F_withoutBase.gltf, Assets/KayKit/gltf/building_G.gltf, Assets/KayKit/gltf/building_G_withoutBase.gltf, Assets/KayKit/gltf/building_H.gltf, Assets/KayKit/gltf/building_H_withoutBase.gltf, Assets/KayKit/gltf/bush.gltf, Assets/KayKit/gltf/car_hatchback.gltf, Assets/KayKit/gltf/car_police.gltf, Assets/KayKit/gltf/car_sedan.gltf, Assets/KayKit/gltf/car_stationwagon.gltf, Assets/KayKit/gltf/car_taxi.gltf, Assets/KayKit/gltf/dumpster.gltf, Assets/KayKit/gltf/firehydrant.gltf, Assets/KayKit/gltf/road_corner.gltf, Assets/KayKit/gltf/road_corner_curved.gltf, Assets/KayKit/gltf/road_junction.gltf, Assets/KayKit/gltf/road_straight.gltf, Assets/KayKit/gltf/road_straight_crossing.gltf, Assets/KayKit/gltf/road_tsplit.gltf, Assets/KayKit/gltf/streetlight.gltf, Assets/KayKit/gltf/trafficlight_A.gltf, Assets/KayKit/gltf/trafficlight_B.gltf, Assets/KayKit/gltf/trafficlight_C.gltf, Assets/KayKit/gltf/trash_A.gltf, Assets/KayKit/gltf/trash_B.gltf, Assets/KayKit/gltf/watertower.gltf|
|Assets/KayKit/obj/citybits_texture.png|1024×1024|—|
|Assets/KayKit/texture/citybits_texture.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/citybits_texture.png|1024×1024|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/base.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bench.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/box_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/box_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_A_withoutBase.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_B_withoutBase.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_C_withoutBase.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_D.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_D_withoutBase.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_E.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_E_withoutBase.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_F.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_F_withoutBase.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_G.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_G_withoutBase.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_H.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/building_H_withoutBase.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/bush_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_hatchback.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_police.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_sedan.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_stationwagon.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/car_taxi.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/dumpster.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/firehydrant.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base_decorated_bushes.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_base_decorated_trees.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_corner.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_corner_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_junction_decorated_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight_decorated_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_straight_decorated_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_tsplit.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_road_tsplit_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_entry.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_entry_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_innerCorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_innerCorner_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_outerCorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_outerCorner_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_straight.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/park_wall_straight_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_corner.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_corner_curved.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_junction.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_straight.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_straight_crossing.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/road_tsplit.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight_old_double.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/streetlight_old_single.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trafficlight_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trash_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/trash_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_D.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/tree_E.gltf, Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/watertower.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/City Builder Bits/window.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/furniturebits_texture.png|1024×1024|Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/armchair.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/armchair_pillows.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_double_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_double_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_single_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/bed_single_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/book_set.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/book_single.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_medium_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cabinet_small_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_medium_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_medium_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_small_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cactus_small_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_A_wood.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_B_wood.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_desk_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_desk_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_stool.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/chair_stool_wood.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/couch.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/couch_pillows.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cup.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/cup_pencils.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/desk_large_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/gameconsole_handheld.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/keyboard.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_desk.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_desk_headphones.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_standing.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/lamp_table.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/monitor.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mouse.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_large_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mousepad_large_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mug_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/mug_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_large_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_large_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_small_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_standing_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pictureframe_standing_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pillow_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/pillow_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_oval_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_oval_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_stripes_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/rug_rectangle_stripes_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_A_big.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_A_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_large_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/shelf_B_small_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_low.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_low_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_medium_long.gltf, Assets/KayKit_Bits_Bundle1_1.0/Furniture Bits/table_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/halloweenbits_texture.png|1024×1024|Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/arch.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/arch_gate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bench.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bench_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/bone_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_melted.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_thin.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candle_triple.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_blue_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_blue_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_brown_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_A_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_bucket_B_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_green_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_orange_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_pink_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_pink_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_purple_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candy_purple_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/candycorn.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/coffin.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/coffin_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/crypt.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_broken.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_gate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_pillar_broken.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_seperate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/fence_seperate_broken.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt_grave.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/floor_dirt_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_A_destroyed.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/grave_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravemarker_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravemarker_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/gravestone.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/haybale.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lantern_hanging.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lantern_standing.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_blue.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_brown.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_green.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_orange.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_pink.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/lollipop_purple.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/maze_short.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/maze_tall.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/path_D.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pillar.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pitchfork.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/plaque.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/plaque_candles.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post_lantern.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/post_skull.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange_jackolantern.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_orange_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow_jackolantern.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/pumpkin_yellow_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/ribcage.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/scarecrow.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/shrine.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/shrine_candles.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_both.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_left.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/sign_right.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/skull.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/skull_candle.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tractor.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_large_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_dead_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_orange_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/tree_pine_yellow_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wagon.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wagon_hay.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wooden_gate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Halloween Bits/wooden_gate_halloween.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx/furniturebits_texture.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/fbx (unity)/furniturebits_texture.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/furniturebits_texture.png|1024×1024|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/armchair.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/armchair_pillows.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_double_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_double_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_single_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/bed_single_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/book_set.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/book_single.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_medium_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cabinet_small_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_medium_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_medium_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_small_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/cactus_small_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_A_wood.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_B_wood.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_stool.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/chair_stool_wood.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/couch.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/couch_pillows.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/lamp_standing.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/lamp_table.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_large_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_large_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_small_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_standing_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pictureframe_standing_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pillow_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/pillow_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_oval_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_oval_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_stripes_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/rug_rectangle_stripes_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_A_big.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_A_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_large_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/shelf_B_small_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_low.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_medium_long.gltf, Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/gltf/table_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/obj/furniturebits_texture.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/Assets/texture/furniturebits_texture.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/contents.png|1920×1080|—|
|Assets/KayKit_Bits_Bundle1_1.0/KayKit_Furniture_Bits_1.0_FREE/sample.png|1920×1080|—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Character/Dummy_prototypebits_texture.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Character/prototypebits_texture.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Character/prototypebits_texture_alt_A.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Character/prototypebits_texture_alt_B.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Character/prototypebits_texture_alt_C.png|1024×1024|—|
|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/prototypebits_texture.png|1024×1024|Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Ammo_Box.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Ammo_Magazine.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Barrel_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Bat.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Box_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Bullet.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Can_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Can_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Coin_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Large_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Large_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Cube_Prototype_Small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_A_Decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Door_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Dummy_Base.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor_Dirt.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Floor_Prototype.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Pistol.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Rifle.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Gun_Sniper.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Locker.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Locker_Decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small_Decorated_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pallet_Small_Decorated_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pillar_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Pillar_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Beam.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Cube.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Cube_Small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Doorway.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Floor.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Floor_Hole.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Pillar.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half_InnerCorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_Half_OuterCorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_InnerCorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Slope_OuterCorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Stairs.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Stairs_Half.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Half.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_OpenCorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Short.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Wall_Slope.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Primitive_Window.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Doorway.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Half.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Target.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Window_Closed.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Wall_Window_Open.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Weaponrack.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Weaponrack_Decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Workbench.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/Workbench_Decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium_Decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/table_medium_long.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_D.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_E.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_pieces_F.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_A_Decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_stand_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_large_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_large_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Prototype Bits/target_wall_small.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/restaurantbits_extra.png|1024×1024|Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl_dirty.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/bowl_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/chair_stool.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_buns.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_carrots.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_cheese.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_dough.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_ham.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_lettuce.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_lid.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_mushrooms.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_onions.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_pepperoni.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_potatoes.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_steak.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/crate_tomatoes.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/cuttingboard.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/dishrack.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/dishrack_plates.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/door_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/door_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/extractorhood.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_small_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/floor_kitchen_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_burger.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_dinner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_chocolate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_strawberry.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_icecream_cone_vanilla.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun_bottom.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_bun_top.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_cooked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_trash.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_burger_uncooked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot_chopped.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_carrot_pieces.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_chopped.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_grated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_cheese_slice.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_dough.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_dough_base.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham_cooked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_ham_trash.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce_chopped.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_lettuce_slice.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom_chopped.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_mushroom_pieces.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion_chopped.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_onion_rings.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni_chopped.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_pepperoni_slices.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato_chopped.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_potato_mashed.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_steak.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_steak_pieces.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_sauce.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_slice.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_tomato_slices.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_vegetableburger_cooked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_ingredient_vegetableburger_uncooked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_cheese_plated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_cheese_slice.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_mushroom_plated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_mushroom_slice.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_pepperoni_plated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_pizza_pepperoni_slice.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_stew.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/food_vegetableburger.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_A_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/fridge_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_cherries.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_cookiesticks.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_decorated_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_decorated_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_chocolate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_strawberry.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_icecream_vanilla.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_bowl_waffles.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cherry.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cone.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cone_stacked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_chocolate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_strawberry.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_icecream_vanilla.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_container_top.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_cookiestick.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_machine.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_scoop.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_chocolate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_strawberry.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_softserve_icecream_vanilla.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/icecream_waffle.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_A_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_B_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_C_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_medium.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/jar_D_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/ketchup.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_half.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_half_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_corner_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_half.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_half_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencabinet_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_backsplash.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_backsplash_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_innercorner_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_backsplash.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_backsplash_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_outercorner_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_backsplash.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_backsplash_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_sink_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_backsplash.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_backsplash_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_decorated_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_A_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_backsplash.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_backsplash_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_B_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchencounter_straight_decorated_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_A_large_decorated_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_B_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/kitchentable_sink_large_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/knife.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/lid_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/menu.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/mustard.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/oven.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_006.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pan_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/papertowel.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pillar_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pillar_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizza_oven.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_closed.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_open.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pizzabox_stacked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate_dirty.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/plate_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_A_stew.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_B_stew.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/pot_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/rollingpin.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/shelf_papertowel.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/shelf_papertowel_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/spoon.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stew_bowl.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stew_pot.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi_countertop.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_multi_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_single.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/stove_single_countertop.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_A_small_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_green.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_red.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/table_round_B_tablecloth_red_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/towelrail.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_decorated_styleB.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_doorway.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_half.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_orderwindow.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_orderwindow_decorated.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_tiles_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_tiles_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed_curtains_green.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_closed_curtains_red.gltf, Assets/KayKit_Bits_Bundle1_1.0/Restaurant Bits/wall_window_open.gltf|
|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacebits_texture.png|1024×1024|Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_D.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_E.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/basemodule_garage.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A_packed.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_A_stacked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B_packed.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargo_B_stacked.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/cargodepot_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/containers_D.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/drill_structure.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dropship.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/dropship_packed.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/eco_module.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lander_base.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/landingpad_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/landingpad_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/lights.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_cargo.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_carriage.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_command.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/mobile_base_frame.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rock_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rock_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rocks_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/rocks_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_base.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_cargo_C.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/roofmodule_solarpanels.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/solarpanel.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_large_sprinkler.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/space_farm_small.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck_large.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/spacetruck_trailer.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/structure_low.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/structure_tall.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_low.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_low_curved.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_mining.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope_inner_corner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_slope_outer_corner.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_tall.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/terrain_tall_curved.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_long_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_long_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_short_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_diagonal_short_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_straight_A.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/tunnel_straight_B.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/water_storage.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/windturbine_low.gltf, Assets/KayKit_Bits_Bundle1_1.0/Space Base Bits/windturbine_tall.gltf|
|Assets/kenney/FBX format/Textures/colormap.png|512×512|—|
|Assets/kenney/GLB format/Textures/colormap.png|512×512|Assets/kenney/GLB format/building-block.glb, Assets/kenney/GLB format/building-corner-bottom.glb, Assets/kenney/GLB format/building-corner-top.glb, Assets/kenney/GLB format/building-corner-window-middle.glb, Assets/kenney/GLB format/building-corner-window-narrow.glb, Assets/kenney/GLB format/building-corner-window-sill.glb, Assets/kenney/GLB format/building-corner-window-top-round.glb, Assets/kenney/GLB format/building-corner-window-top-square.glb, Assets/kenney/GLB format/building-corner-window.glb, Assets/kenney/GLB format/building-corner.glb, Assets/kenney/GLB format/building-door-window-narrow.glb, Assets/kenney/GLB format/building-door-window.glb, Assets/kenney/GLB format/building-door.glb, Assets/kenney/GLB format/building-edges-door.glb, Assets/kenney/GLB format/building-sample-house-a.glb, Assets/kenney/GLB format/building-sample-house-b.glb, Assets/kenney/GLB format/building-sample-house-c.glb, Assets/kenney/GLB format/building-sample-tower-a.glb, Assets/kenney/GLB format/building-sample-tower-b.glb, Assets/kenney/GLB format/building-sample-tower-c.glb, Assets/kenney/GLB format/building-sample-tower-d.glb, Assets/kenney/GLB format/building-steps-narrow-windows-round.glb, Assets/kenney/GLB format/building-steps-narrow-windows.glb, Assets/kenney/GLB format/building-steps-narrow.glb, Assets/kenney/GLB format/building-steps-wide.glb, Assets/kenney/GLB format/building-window-awnings.glb, Assets/kenney/GLB format/building-window-balcony.glb, Assets/kenney/GLB format/building-window-door-window-round.glb, Assets/kenney/GLB format/building-window-door-window.glb, Assets/kenney/GLB format/building-window-large-left.glb, Assets/kenney/GLB format/building-window-large-middle.glb, Assets/kenney/GLB format/building-window-large-right.glb, Assets/kenney/GLB format/building-window-large.glb, Assets/kenney/GLB format/building-window-left-sill.glb, Assets/kenney/GLB format/building-window-left.glb, Assets/kenney/GLB format/building-window-right-sill.glb, Assets/kenney/GLB format/building-window-right.glb, Assets/kenney/GLB format/building-window-sill.glb, Assets/kenney/GLB format/building-window-wide-sill.glb, Assets/kenney/GLB format/building-window-wide.glb, Assets/kenney/GLB format/building-window.glb, Assets/kenney/GLB format/building-windows-high-middle.glb, Assets/kenney/GLB format/building-windows-high-top-round.glb, Assets/kenney/GLB format/building-windows-high-top-square.glb, Assets/kenney/GLB format/building-windows-round.glb, Assets/kenney/GLB format/building-windows-sills-round.glb, Assets/kenney/GLB format/building-windows-sills.glb, Assets/kenney/GLB format/building-windows.glb, Assets/kenney/GLB format/detail-ac-a.glb, Assets/kenney/GLB format/detail-ac-b.glb, Assets/kenney/GLB format/door-brown-glass.glb, Assets/kenney/GLB format/door-brown-window.glb, Assets/kenney/GLB format/door-brown.glb, Assets/kenney/GLB format/door-white-glass.glb, Assets/kenney/GLB format/door-white-window.glb, Assets/kenney/GLB format/door-white.glb, Assets/kenney/GLB format/roof-flat-awning-a.glb, Assets/kenney/GLB format/roof-flat-awning-b.glb, Assets/kenney/GLB format/roof-flat-awning-c.glb, Assets/kenney/GLB format/roof-flat-border-center-corner.glb, Assets/kenney/GLB format/roof-flat-border-center.glb, Assets/kenney/GLB format/roof-flat-border-corner-slanted-passage.glb, Assets/kenney/GLB format/roof-flat-border-corner-slanted.glb, Assets/kenney/GLB format/roof-flat-border-corner.glb, Assets/kenney/GLB format/roof-flat-border-end.glb, Assets/kenney/GLB format/roof-flat-border-side.glb, Assets/kenney/GLB format/roof-flat-border-straight.glb, Assets/kenney/GLB format/roof-flat-center.glb, Assets/kenney/GLB format/roof-flat-corner-high.glb, Assets/kenney/GLB format/roof-flat-corner.glb, Assets/kenney/GLB format/roof-flat-detail-a.glb, Assets/kenney/GLB format/roof-flat-detail-b.glb, Assets/kenney/GLB format/roof-flat-detail-c.glb, Assets/kenney/GLB format/roof-flat-detail-d.glb, Assets/kenney/GLB format/roof-flat-top.glb, Assets/kenney/GLB format/roof-gable-corner.glb, Assets/kenney/GLB format/roof-gable-end.glb, Assets/kenney/GLB format/roof-gable.glb, Assets/kenney/GLB format/roof-slanted-corner-a.glb, Assets/kenney/GLB format/roof-slanted-corner-b.glb, Assets/kenney/GLB format/roof-slanted-corner-c.glb, Assets/kenney/GLB format/roof-slanted-corner-inner.glb, Assets/kenney/GLB format/roof-slanted-detail.glb, Assets/kenney/GLB format/roof-slanted-flat.glb, Assets/kenney/GLB format/roof-slanted-window.glb, Assets/kenney/GLB format/roof-slanted.glb, Assets/kenney/GLB format/window-brown-detailed.glb, Assets/kenney/GLB format/window-brown-large.glb, Assets/kenney/GLB format/window-brown-narrow.glb, Assets/kenney/GLB format/window-brown-round-low.glb, Assets/kenney/GLB format/window-brown-round-middle.glb, Assets/kenney/GLB format/window-brown-round-narrow.glb, Assets/kenney/GLB format/window-brown-round-top.glb, Assets/kenney/GLB format/window-brown-round-wide.glb, Assets/kenney/GLB format/window-brown-tall.glb, Assets/kenney/GLB format/window-brown-wide.glb, Assets/kenney/GLB format/window-brown.glb, Assets/kenney/GLB format/window-white-detailed.glb, Assets/kenney/GLB format/window-white-large.glb, Assets/kenney/GLB format/window-white-narrow.glb, Assets/kenney/GLB format/window-white-round-low.glb, Assets/kenney/GLB format/window-white-round-middle.glb, Assets/kenney/GLB format/window-white-round-narrow.glb, Assets/kenney/GLB format/window-white-round-top.glb, Assets/kenney/GLB format/window-white-round-wide.glb, Assets/kenney/GLB format/window-white-tall.glb, Assets/kenney/GLB format/window-white-wide.glb, Assets/kenney/GLB format/window-white.glb|
|Assets/kenney/more/FBX format/Textures/colormap.png|512×512|—|
|Assets/kenney/more/GLB format/Textures/colormap.png|512×512|Assets/kenney/more/GLB format/bridge.glb, Assets/kenney/more/GLB format/building-archery.glb, Assets/kenney/more/GLB format/building-cabin.glb, Assets/kenney/more/GLB format/building-castle.glb, Assets/kenney/more/GLB format/building-dock.glb, Assets/kenney/more/GLB format/building-farm.glb, Assets/kenney/more/GLB format/building-house.glb, Assets/kenney/more/GLB format/building-market.glb, Assets/kenney/more/GLB format/building-mill.glb, Assets/kenney/more/GLB format/building-mine.glb, Assets/kenney/more/GLB format/building-port.glb, Assets/kenney/more/GLB format/building-sheep.glb, Assets/kenney/more/GLB format/building-smelter.glb, Assets/kenney/more/GLB format/building-tower.glb, Assets/kenney/more/GLB format/building-village.glb, Assets/kenney/more/GLB format/building-wall.glb, Assets/kenney/more/GLB format/building-walls.glb, Assets/kenney/more/GLB format/building-watermill.glb, Assets/kenney/more/GLB format/building-wizard-tower.glb, Assets/kenney/more/GLB format/dirt-lumber.glb, Assets/kenney/more/GLB format/dirt.glb, Assets/kenney/more/GLB format/grass-forest.glb, Assets/kenney/more/GLB format/grass-hill.glb, Assets/kenney/more/GLB format/grass.glb, Assets/kenney/more/GLB format/path-corner-sharp.glb, Assets/kenney/more/GLB format/path-corner.glb, Assets/kenney/more/GLB format/path-crossing.glb, Assets/kenney/more/GLB format/path-end.glb, Assets/kenney/more/GLB format/path-intersectionA.glb, Assets/kenney/more/GLB format/path-intersectionB.glb, Assets/kenney/more/GLB format/path-intersectionC.glb, Assets/kenney/more/GLB format/path-intersectionD.glb, Assets/kenney/more/GLB format/path-intersectionE.glb, Assets/kenney/more/GLB format/path-intersectionF.glb, Assets/kenney/more/GLB format/path-intersectionG.glb, Assets/kenney/more/GLB format/path-intersectionH.glb, Assets/kenney/more/GLB format/path-square-end.glb, Assets/kenney/more/GLB format/path-square.glb, Assets/kenney/more/GLB format/path-start.glb, Assets/kenney/more/GLB format/path-straight.glb, Assets/kenney/more/GLB format/river-corner-sharp.glb, Assets/kenney/more/GLB format/river-corner.glb, Assets/kenney/more/GLB format/river-crossing.glb, Assets/kenney/more/GLB format/river-end.glb, Assets/kenney/more/GLB format/river-intersectionA.glb, Assets/kenney/more/GLB format/river-intersectionB.glb, Assets/kenney/more/GLB format/river-intersectionC.glb, Assets/kenney/more/GLB format/river-intersectionD.glb, Assets/kenney/more/GLB format/river-intersectionE.glb, Assets/kenney/more/GLB format/river-intersectionF.glb, Assets/kenney/more/GLB format/river-intersectionG.glb, Assets/kenney/more/GLB format/river-intersectionH.glb, Assets/kenney/more/GLB format/river-start.glb, Assets/kenney/more/GLB format/river-straight.glb, Assets/kenney/more/GLB format/sand-desert.glb, Assets/kenney/more/GLB format/sand-rocks.glb, Assets/kenney/more/GLB format/sand.glb, Assets/kenney/more/GLB format/stone-hill.glb, Assets/kenney/more/GLB format/stone-mountain.glb, Assets/kenney/more/GLB format/stone-rocks.glb, Assets/kenney/more/GLB format/stone.glb, Assets/kenney/more/GLB format/unit-house.glb, Assets/kenney/more/GLB format/unit-mansion.glb, Assets/kenney/more/GLB format/unit-mill.glb, Assets/kenney/more/GLB format/unit-ship-large.glb, Assets/kenney/more/GLB format/unit-ship.glb, Assets/kenney/more/GLB format/unit-tower.glb, Assets/kenney/more/GLB format/unit-tree.glb, Assets/kenney/more/GLB format/unit-wall-tower.glb, Assets/kenney/more/GLB format/water-island.glb, Assets/kenney/more/GLB format/water-rocks.glb, Assets/kenney/more/GLB format/water.glb|
|Assets/kenney/more/OBJ format/Textures/colormap.png|512×512|—|
|Assets/kenney/more/Textures/variation-a.png|512×512|—|
|Assets/kenney/more/Textures/variation-b.png|512×512|—|
|Assets/kenney/OBJ format/Textures/colormap.png|512×512|—|
|Assets/kenney/Textures/variation-a.png|512×512|—|
|Assets/kenney/Textures/variation-b.png|512×512|—|
|Assets/rooms/2girls.png|1536×1024|Scenes/rooms/Room515.tscn|
|Assets/rooms/bottle.png|268×781|Scenes/rooms/Room515.tscn|
|Assets/rooms/crt_tv_1.png|1024×1024|—|
|Assets/rooms/crt_tv_2.png|1024×1024|—|
|Assets/rooms/crt_tv_4.png|1024×1024|—|
|Assets/rooms/crt_tv_5.png|1024×1024|—|
|Assets/rooms/crt_tv_7.png|1024×1024|—|
|Assets/rooms/crt_tv_8.png|1024×1024|—|
|Assets/rooms/kitchen-window.png|848×973|Scenes/rooms/Room515.tscn|
|Assets/rooms/pin1.png|1137×851|Scenes/rooms/Room515.tscn|
|Assets/rooms/room1.png|1536×1024|—|
|Assets/rooms/room2.png|1536×1024|—|
|Assets/rooms/room3.png|1536×1024|—|
|Assets/rooms/room4.png|1536×1024|—|
|Assets/rooms/trow/shirt.png|151×146|Scripts/cloth_ball.gd|
|Assets/rooms/trow/underwear.png|151×146|Scripts/cloth_ball.gd|
|Assets/rooms/window.png|547×390|Scenes/rooms/Room515.tscn|
|Assets/single/basket.png|749×956|Scenes/rooms/games/basketball/laundry_basket.tscn|
|Assets/single/bof-icon.png|120×125|Scenes/overlay_menu.tscn|
|Assets/single/bubble-chat-info.png|1400×646|Scenes/rooms/games/basketball/basketball.tscn, Scenes/rooms/games/catch/catch_game.tscn|
|Assets/single/bubble-chat.png|1400×646|—|
|Assets/single/bubble-chat2.png|1400×646|Scenes/rooms/ShiranRoom.tscn, Scenes/rooms/taliRoom.tscn|
|Assets/single/bubble-chat3.png|1400×646|Scenes/rooms/miriRoom.tscn|
|Assets/single/dailog-icon.png|120×125|Scenes/overlay_menu.tscn|
|Assets/single/exit-icon.png|120×125|Scenes/overlay_menu.tscn|
|Assets/single/genie_lamp/lamp_Lampada_baseColor.png|2048×2048|—|
|Assets/single/genie_lamp/lamp_Lampada_metallicRoughness.png|2048×2048|—|
|Assets/single/genie_lamp/lamp_Lampada_normal.png|2048×2048|—|
|Assets/single/genie_lamp/textures/Lampada_baseColor.png|2048×2048|—|
|Assets/single/genie_lamp/textures/Lampada_metallicRoughness.png|2048×2048|—|
|Assets/single/genie_lamp/textures/Lampada_normal.png|2048×2048|—|
|Assets/single/longBottom_blinn1SG_baseColor.png|4096×4096|—|
|Assets/single/longBottom_blinn1SG_metallicRoughness.png|4096×4096|—|
|Assets/single/longBottom_blinn1SG_normal.png|4096×4096|—|
|Assets/single/longBottom_lambert3SG_baseColor.png|4096×4096|—|
|Assets/single/main-menu-bg.png|1920×1080|Scenes/overlay_menu.tscn|
|Assets/single/MainTex.png|4096×4096|—|
|Assets/single/map-button.png|120×125|Scenes/overlay_menu.tscn|
|Assets/single/mark.png|75×75|Scenes/menu/tab_map.tscn|
|Assets/single/Props.png|2048×2048|—|
|Assets/single/save-icon.png|120×125|Scenes/overlay_menu.tscn|
|Assets/single/settings-icon.png|120×125|Scenes/overlay_menu.tscn|
|Assets/single/window.png|1024×1024|—|
|Assets/single/wood-sign.png|800×614|Scenes/main.tscn|

### .svg 1

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|icon.svg||project.godot|

### .ttf 47

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/fonts/mk5style.ttf||Scenes/rooms/games/fight/battle_scene.tscn|
|Assets/fonts/SN_alice.ttf||—|
|Assets/fonts/SN_anafim.ttf||—|
|Assets/fonts/SN_aqua.ttf||—|
|Assets/fonts/Sn_armilado.ttf||—|
|Assets/fonts/Sn_armilado_mechuba.ttf||—|
|Assets/fonts/SN_azrash.ttf||—|
|Assets/fonts/SN_blompa.ttf||—|
|Assets/fonts/SN_bloom.ttf||Scenes/rooms/ShiranRoom.tscn, Scenes/rooms/miriRoom.tscn, Scenes/rooms/taliRoom.tscn, Scenes/start.tscn|
|Assets/fonts/Sn_brakim.ttf||—|
|Assets/fonts/Sn_chedva Regular.ttf||—|
|Assets/fonts/SN_futball-narrow-bold.ttf||—|
|Assets/fonts/SN_futball_bold-vrs2.ttf||—|
|Assets/fonts/SN_futball_bold_round Regular.ttf||—|
|Assets/fonts/Sn_gavriel sk Regular.ttf||—|
|Assets/fonts/SN_graffiti.ttf||—|
|Assets/fonts/SN_hadar_school.ttf||—|
|Assets/fonts/SN_hisardut.ttf||—|
|Assets/fonts/SN_katsefet.ttf||—|
|Assets/fonts/SN_kishkushim_1.ttf||—|
|Assets/fonts/SN_kishkushim_2.ttf||—|
|Assets/fonts/SN_kishkushim_3.ttf||—|
|Assets/fonts/SN_kiyufim.ttf||—|
|Assets/fonts/SN_macolet.ttf||—|
|Assets/fonts/SN_messy.ttf||—|
|Assets/fonts/SN_messy_bold.ttf||—|
|Assets/fonts/SN_messy_fill.ttf||—|
|Assets/fonts/SN_modernization.ttf||—|
|Assets/fonts/SN_mr_comics.ttf||—|
|Assets/fonts/SN_pnina.ttf||—|
|Assets/fonts/Sn_ponpon.ttf||—|
|Assets/fonts/SN_sabres.ttf||—|
|Assets/fonts/SN_sad_hataim.ttf||—|
|Assets/fonts/SN_sadot.ttf||—|
|Assets/fonts/Sn_shiranke-thin.ttf||—|
|Assets/fonts/Sn_shiranke.ttf||—|
|Assets/fonts/SN_sipurim.ttf||—|
|Assets/fonts/SN_slichot.ttf||—|
|Assets/fonts/SN_tchelet.ttf||—|
|Assets/fonts/SN_technologia.ttf||—|
|Assets/fonts/SN_tishu_paper.ttf||—|
|Assets/fonts/SN_toys.ttf||—|
|Assets/fonts/SN_tsabim.ttf||—|
|Assets/fonts/SN_tsvaee.ttf||—|
|Assets/fonts/SN_wet_michol.ttf||—|
|Assets/fonts/SN_yaakov.ttf||—|
|Assets/fonts/SN_zer_prachim.ttf||—|

### .wav 5

|נתיב|מבנה וקליפים או ממדי PNG|מקור ההפניה|
|---|---|---|
|Assets/Sounds/matos_sound.wav||—|
|Assets/Sounds/poti_sound.wav||—|
|Assets/Sounds/tziki_sound.wav||—|
|Assets/Sounds/Under-the-Big-Top.wav||Scenes/rooms/games/catch/catch_game.tscn|
|Assets/start/kliper-zar.wav||Scenes/start.tscn|








