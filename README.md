# Smart Quiz

## Add content in Firebase Console

The app reads learning content from Cloud Firestore and opens media stored in
Firebase Storage. Create the collections and fields below in the Firebase
Console. Documents are managed by the administrator; the app does not provide
student write controls for discussions or groups.

### Exam categories and quizzes

Create `exam_categories/{categoryId}` documents. Dashboard category IDs are:
`question_bank`, `job_solutions`, `teacher_registration`, `bank_preparation`,
`bcs_question_bank`, and `practice`. Add a `title` field if you want the name
in smart search to differ from the document ID.

Anyone can open **নিজের তৈরি পরীক্ষা**, select MCQs across subjects, chapters,
and sessions, and take that custom exam in the app. The A4 PDF/print action
opens an editable two-column A4 preview for name, roll, ID, and address. After
filling the fields, choose **প্রিন্ট / PDF সেভ** and then **Save as PDF**.

Add sets under
`exam_categories/{categoryId}/sets/{setId}`:

| Field | Type | Required |
| --- | --- | --- |
| `title` | string | Yes |
| `description` | string | No |
| `questionCount` | number | No |

Add questions under
`exam_categories/{categoryId}/sets/{setId}/questions/{questionId}`:

| Field | Type | Required |
| --- | --- | --- |
| `question` | string | Yes |
| `options` | array of strings (at least 2) | Yes |
| `answerIndex` | number, zero-based | Yes |
| `explanation` | string | No |

Open the `বাংলা` subject. Its chapter list has an admin-only `ব্যাকরণ যোগ`
button that creates the `বাংলা ভাষা ও ব্যাকরণ` chapter and adds the 49 topic
names from `ব্যাকরণ.docx` as ordered sessions. Existing matching topic names
are skipped. The admin-only quiz icon imports 143 multiple-choice questions
from `ধ্বনি ও বর্ণ.docx` into the `ধ্বনি` session; previously imported question
IDs are skipped. Students can choose `প্রশ্ন দেখুন` for the existing question
flow or `পরীক্ষা দিন` to enter an exact question range (default `১-৫`), such as
`৩১ থেকে ৬০`. The selected range is presented in order. Answers can be submitted
at any time; unanswered questions are excluded from the score denominator and
shown separately.

### Study routine

Add documents to `study_routines` with `day` (Bangla weekday, or any value
when using “সব দিন”), `subject`, `startTime`, and `description` string fields.

The shared 60-day plan is implemented but hidden for now. To enable it later,
set `enableSixtyDayRoutine` to `true` in `lib/study_plan_config.dart` and
deploy the updated app and Firestore rules. Admins can then assign chapters to
each day; students can take a custom exam from that day's chapters. Plan data is stored in
`study_plans/shared_60_day/days/{dayId}` with `dayNumber` and a `topics` list
containing `subjectId`, `subjectName`, `chapterId`, and `chapterName`.

### Videos, PDFs, and audio

Upload files to Storage, preferably under
`study_media/{type}/{fileName}`, where `type` is `video`, `pdf`, or `audio`.
Create matching documents in the `study_media` collection:

| Field | Type | Required |
| --- | --- | --- |
| `type` | string: `video`, `pdf`, or `audio` | Yes |
| `title` | string | Yes |
| `category` | string | No |
| `description` | string | No |
| `storagePath` | string: Storage object path (or `gs://` URL) | Yes* |
| `durationSeconds` | number | No |
| `url` | string: direct URL fallback | No |

*Use `url` instead only when the file is hosted outside Firebase Storage.

### Discussions and groups

- `discussion_posts/{postId}`: `title`, `content`, and `author` strings.
- `discussion_posts/{postId}/comments/{commentId}`: `author` and `content` strings.
- `study_groups/{groupId}`: `name` and `description` strings; optional numeric
  `memberCount`.

Firestore content reads are public so students can use the app without signing
in. App writes are limited to the Firebase Auth account configured as the admin
in `lib/admin_config.dart` and `firestore.rules`. Sign in through the lock icon;
the app recognizes that account automatically, so no `admins` collection or
UID document needs to be created. If the admin account changes, update the
email in both files and redeploy the Firestore rules.

Admins can then use the + buttons in a category to create a quiz set and add
four-option questions, selecting the correct answer. To publish these updated
Firestore rules, sign in with Firebase CLI and run:

```powershell
firebase deploy --only firestore:rules --project learning-apps-92297-1663e
```

Storage has separate security rules. Configure read access for the media files
before publishing them. The in-app package screen does not process bKash
payments; checkout remains disabled.
