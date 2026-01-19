# Introduction to Computer Security

Welcome to the Spring 2026 offering of CSCI 476! This class provides a hands-on introduction to various computer security topics.

## Class Time and Location

The class meets MWF at 4:10 to 5:00 p.m. in Barnard Hall 103.

## Course Outcomes

By the end of this course, students should:

- Understand the principles of computer security.
- Understand a variety of relevant vulnerabilities, attacks, and mitigations.
- Be familiar with the software, web, network, and cryptography aspects of computer security.
- Be able to develop a threat model, assess potential security weaknesses, and think from the perspective of an attacker.
- Be able to make technical decisions during development of software with security in mind.

## Acknowledgements

Thank you to Reese Pearsall, Travis Peters, and previous CSCI 476 students that have helped develop this course.

Thank you to Yan Shoshitaishvili, Connor Nelson, and others that developed the *Intro to Cybersecurity* and *CSE 365* [pwn.college](https://pwn.college) dojos. This course makes use of the corresponding challenges and structure.

## Communication

Discord will be used for class discussions outside of the classroom. You will want to join the `#csci-476-computer-security` channel. Please ask general course questions in the course Discord channel. This will provide an opportunity for the instructor, TA, and other classmates to answer and for the response to be shared with all.

Use this link to join the server: [https://discord.gg/rNSdvWSzcJ](https://discord.gg/rNSdvWSzcJ).
Once you've joined, you'll need to sign up to receive notifications. You can do this by going to the `#role-spam` channel and entering the command: `!join-476`.

The instructor and TA can also be reached by email.

- Instructor: Prof. Matt Revelle ([matthew.revelle@montana.edu](mailto:matthew.revelle@montana.edu))
- TA: Jacob Tanner ([jacob.tanner@student.montana.edu](mailto:jacob.tanner@student.montana.edu))

## Readings

Any selected readings will be chosen from freely available sources.

## Office Hours

My office is at Norm Asbjornson Hall 253A and my regular office hours are:

<!-- - M: 1200–1300; W: 1200-1300, 1400-1500 -->
- MW: 1330-1500

Please feel free to schedule an appointment with me outside of those hours.

TA office hours are:

- M: 1410-1510; W: 1510-1610

TA office hours are held at the Student Success Center located at Barnard Hall 259.

## Equipment

A computer with a web browser and Internet connection capable of accessing and using [pwn.college](https://pwn.college).

## Content

Lecture slides and any reading assignments can be found in the course schedule table. Assignment challenges will be made available throughout the semester at [https://pwn.college/csci476-s2026~a29c3a0e/](https://pwn.college/csci476-s2026~a29c3a0e/).

## Course Schedule

Please note the schedule may be adjusted during the semester as needed.

### Classes

Class videos are available from the [class Panopto folder](https://montana.hosted.panopto.com/Panopto/Pages/Sessions/List.aspx?folderID=b9c92ca2-01b8-40e2-9b37-b3ca0053fb1d).

{% include 'includes/table.md' %}

### <a name="assignments"></a>Assignments
Name | Description | Posted Date | Checkpoint Due Date | Due Date
--- | --- | --- | --- | ---
Assignment 1 | Introduction to pwn.college and Linux | 2026 Jan 14 | 2026 Jan 18 | 2026 Jan 21
Assignment 2 | Workings of the Web | 2026 Jan 19 | 2026 Jan 25 | 2026 Feb 01
Assignment 3 | Web Security| 2026 Feb 02 | 2026 Feb 08 | 2026 Feb 15
Assignment 4 | Computing 101 | 2026 Feb 16 | 2026 Feb 22 | 2026 Mar 01
Assignment 5 | Reverse Engineering | 2026 Mar 02 | 2026 Mar 08 | 2026 Mar 22
Assignment 6 | Binary Exploitation | 2026 Mar 23 | 2026 Mar 29 | 2026 Apr 05
Assignment 7 | Intercepting Communications | 2026 Apr 06 | 2026 Apr 12 | 2026 Apr 19
Assignment 8 | Cryptography | 2026 Apr 20 | 2026 Apr 26 | 2026 May 03

Assignments are available at: [https://pwn.college/csci476-s2026~a29c3a0e/](https://pwn.college/csci476-s2026~a29c3a0e/).

### Exams

Exams will be taken in class and are closed book. A single sheet of paper (no larger in area than A4 paper size, 8.27 in x 11.7 in) of notes is permitted for both exams.

See the class schedule for the date of the midterm exam.

The final exam will be held on Wednesday, May 6 at 4:00&ndash;5:50 PM.

## Challenge Work Days
Scheduled classes will be used for both lectures and challenge work days. We will meet on challenge work days in the classroom and the instructor and/or TA will be available to answer questions about challenges.

## Collaboration Policy
Students are encouraged to discuss course material and collaborate at a high level. All work is submitted and graded as an individual.

When it comes to challenges, you may:

- Share ideas with other students in the class.
- Help other students troubleshoot problems.
- Give hints or provide references to slides and other course material to students seeking help.

You may **not**:

- Share your code and solutions with others.
- Obtain a flag on behalf of another student.
- Submit flags that you did not find.

## Generative AI Policy
In this course, you are encouraged to use generative AI to summarize course material and search for answers to specific questions. All uses of generative AI are permitted, but I suggest you use it for targeted support rather than attempt to have it generate all code for challenges.

When requesting help from the instructor or TA, please be open about your use of generative AI. This helps us understand which portions of the project code you have not written.

## Grading

Percentage | Item | Description
--- | --- | ---
45% | **Assignments** | Assigned challenge problems organized into modules.
45% | **Exams** | In-class midterm and final exams will be used to assess your knowledge of topics covered in the course.
10% | **Attendance** | All students are expected to attend class meetings. Students must attend at least 80% of class meetings in order to receive full credit for attendance.

### Assignments
Assignment grades are based on the completion of assignment challenges. Each assignment contains many specific challenges which you will need to solve by finding and submitting a flag. The assignments are available on the [course's pwn.college dojo](https://pwn.college/csci476-s2025~29ccaab5).

When you solve a challenge, you will be granted a unique string value which is called a flag. You will submit this flag one the pwn.college site in order to receive credit for solving that challenge.

There will be an estimate number of nine total assignments released over time. Each assignment includes both a checkpoint grade and a completion grade. Assignment checkpoints are due a week after the assignment is released and are worth 30% of the overall assignment grade. If you have solved 30% of the assignment challenges, you will receive credit for the checkpoint.

The remaining 70% of the assignment grade is based on overall completion of the challenges. That portion of the grade is computed based on the total number of challenges completed from the total number of challenges in the assignment. E.g., if an assignment includes a total of 60 challenges and you complete 50 of the challenges, you will receive and 83% (50/60) for that portion of your assignment grade. If you earned the checkpoint credit and finished 50/60 challenges overall, your grade for the assignment would be 100\*0.3 (checkpoint) + 83\*0.7 (completion) = 88.1.

## Grading Scale
- 93+: A
- 90+: A-
- 87+: B+
- 83+: B
- 80+: B-
- 77+: C+
- 73+: C
- 70+: C-
- 67+: D+
- 63: D
- 60: D-

## Late Assignment Policy
Assignments are due end-of-day in the [Anywhere on Earth (AoE)](https://time.is/Anywhere_on_Earth) time zone for the posted due date. Before March 9, Mountain Time is 5 hours behind AoE; after March 9, Mountain Time is 6 hours behind AoE. If an assignment is due end-of-day March 1 AoE, then it is due the next day (March 2) at 4:59 AM Mountain Time. If it is due end-of-day March 20 AoE, then it is due the next day (March 21) at 5:59 AM Mountain Time.

Challenges can be completed after the due date but will receive a 50% late penalty.

## Academic Misconduct
Academic integrity is critical in education and scientific research.

Please contact the instructor immediately if you believe you have mistakenly acted in a way that could be considered academic misconduct. The instructor can help you determine if a violation has occurred and then appropriately manage any violation.

If the instructor discovers academic misconduct on their own, it will be reported to the Dean of Students.

All students should be familiar with the [Code of Student Conduct](https://www.montana.edu/policy/student_conduct/). This document defines academic misconduct and the most pertinent sections are included below for reference.

**Cheating**—giving, using, or attempting to use unauthorized materials, information, notes, study aids, or other devices in any academic exercise including unauthorized communication of information. Examples of cheating include copying from another student's paper, receiving unauthorized assistance during a quiz, test, or examination, using books, notes, or other devices such as calculators unless authorized, acquiring without authorization copies of tests or examinations before the scheduled exercise, copying reports, laboratory work, computer programs, or files from other students.

**Plagiarism**—presenting the work of another as one's own without proper acknowledgment. Examples of plagiarism include submitting as one's own work the work of another student, a ghostwriter, or a commercial writing service, directly quoting from a source without acknowledgment, paraphrasing or summarizing another's work without acknowledging the source, or using facts, figures, graphs, charts, or information without acknowledging the source. Plagiarism may occur orally or in writing and may involve computer programs and files, research designs, distinctive figures of speech, ideas and images, or any other information that belongs to another person and is not acknowledged as such. Inadvertent or unintentional misuse or appropriation of another's work (such as relying heavily on source material that is not expressly acknowledged) is considered plagiarism. It is also considered Plagiarism when collaborating on work with the knowledge that the collaboration is not authorized or will not be reported.

**Facilitating academic misconduct**—giving assistance or attempting to assist another in the commitment of academic misconduct.
