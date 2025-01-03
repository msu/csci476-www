# Computer Security

## Introduction

Welcome to the spring 2024 offering of CSCI 476! This class provides a hands-on introduction to various computer security topics.

## Class Time and Location

The class meets MWF at 4:10 to 5:00 p.m. in Barnard Hall 103.

## Course Outcomes

By the end of this course, students should:

- Understand the principles of computer security.
- Understand a variety of relevant vulnerabilities, attacks, and mitigations.
- Be familiar with the software, network, and cryptography aspects of computer security.
- Be able to develop a threat model, assess potential security weaknesses, and think from the perspective of an attacker.
- Be able to make technical decisions during development of software with security in mind.

## Acknowledgements

Thank you to Reese Pearsall, Travis Peters, other MSU faculty, and previous CSCI 476 students that have helped develop this course.

The course slides used are based on slides developed by Reese Pearsall. The labs are based on the [SEED labs](https://seedsecuritylabs.org).


## Communication

Discord will be used for course announcements and discussions outside of class. Announcements will also be posted to Brightspace. Please ask any general course questions in the course Discord channel. This will provide an opportunity for the instructor, TA, and other classmates to answer and for the response to be shared with all.

Use this link to join the server: [https://discord.gg/FuVs76gYKp](https://discord.gg/FuVs76gYKp).
Once you've joined, you'll need to sign up to receive notifications. You can do this by going to the #role-spam channel and entering the command: `!join-476`.

You will want to join the `#476-general` and `#announcements` channels under the `CSCI-476-COMPUTER-SECURITY` category.

The instructor and TA can also be reached by email.

- Prof. Matt Revelle: matthew.revelle@montana.edu
- Nishu Nath: nishu.nath@student.montana.edu

I am often able to respond sooner, but please understand that sometimes I will be unable to respond to Discord messages and emails until the next business day.

## Readings

The primary textbook is:

- _Computer & Internet Security: A Hands-on Approach_ by Wenliang Du (3rd ed.)

We will additionally review topical papers and articles.

## Office Hours

My office is at Norm Asbjornson Hall 253A and my regular office hours are:

- M: 1200–1300; W: 1200-1300, 1400-1500

Please feel free to schedule an appointment with me outside of those hours.

TA office hours are:

- R: 1410–1610

TA office hours are held at the Student Success Center located at Barnard Hall 259.

## Equipment

We will use Ubuntu virtual machines (VMs) to run class labs. Students will receive instructions on how to use a VM to run the class lab environments.

## Content

Lecture slides and reading assignments can be found in the class schedule table. Lab descriptions will be posted in the [labs table](index.md#labs).

## Course Schedule

Please note the schedule may be adjusted during the semester as needed.

### Classes

Class videos are available from the [class Panopto folder](https://montana.hosted.panopto.com/Panopto/Pages/Sessions/List.aspx?folderID=03ebd14f-cd0c-42fd-a5de-b0fb00034a62).

{% include 'includes/table.md' %}

### <a name="labs"></a>Labs
Name | Description | Posted Date | Due Date
--- | --- | --- | ---
Lab 1 | [setuid Programs & Environment Variables](labs/lab_01.md) | 2024 Jan 31 | 2024 Feb 11
Lab 2 | [Shellshock](labs/lab_02.md) | 2024 Feb 09 | 2024 Feb 18
Lab 3 | [Stack-based Buffer Overflow](labs/lab_03.md) | 2024 Feb 21 | 2024 Mar 4
Lab 4 | [SQL Injection](labs/lab_04.md) | 2024 Mar 01 | 2024 Mar 10
Lab 5 | [Cross-site Scripting](labs/lab_05.md) | 2024 Mar 18 | 2024 Mar <s>24</s> 25
Lab 6 | [TCP/IP Attacks](labs/lab_06.pdf) | 2024 Mar 27 | 2024 Apr 02
Lab 7 | [DNS Attacks](labs/lab_07.md) | 2024 Apr 05 | 2024 Apr 14
Lab 8 | [Symmetric-Key Encryption](labs/lab_08.md) | 2024 Apr 12 | 2024 Apr 21
Lab 9 | [MD5 Collisions](labs/lab_09.md) | 2024 Apr 22 | 2024 Apr 28

A separate page with instructions for each project will be provided as the projects are released.

Source code for the labs are available from [this GitHub repository](https://github.com/drone29a/csci476-code).

The Apporto login page is located at: [https://montanastate.apporto.com](https://montanastate.apporto.com).

### Research Project
The research project allows you to explore a security-related topic of your choice and either write a paper or give a presentation on your selected topic. You may choose any security-related topic but it must also be approved by the instructor. It is expected that research topics will either be different or significantly more in-depth than the topics covered in course lectures and labs.

Research project submissions are due 2024 Apr 21. Please see the [research project page](research_project.md) for detailed information about project requirements.

### Exams
This course has a final exam taken in class. A single sheet of paper (no larger in area than A4 paper size, 8.27 in x 11.7 in) of notes is permitted for the final exam. The exam will include conceptual questions about topics covered throughout the semester.

The final exam is schedule for May 6 at 4:00 to 5:50 p.m.

## Lab Work Days
Scheduled classes will be used for both lectures and lab work days. We will meet on lab work days in the classroom and the instructor and/or TA will be available to answer questions about the lab.

## Collaboration Policy
Students are encouraged to discuss course material and collaborate at a high level. All work is submitted and graded as an individual.

When it comes to labs, you may:

- Share ideas with other students in the class.
- Help other students troubleshoot problems.
- Give hints or provide textbook page numbers/slide numbers to students seeking help.

You may **not**:

- Share your code and solutions with other students.
- Submit solutions that you did not write.
- Modify another student's solution and claim it as your own.
- Share your report or solutions directly on Discord.



## Grading
Percentage | Item | Description
--- | --- | ---
70% | **Labs** | The labs are the primary assignments in this class. Labs are hands-on activities where you exploit the vulnerabilities discussed in lectures. There will be approximately nine labs in the course and each lab equally contributes to the overall grade.
15% | **Research Project** | The research project allows you to explore a security-related topic of your choice.
15% | **Final Exam** | The final exam is an in-class, cumulative exam.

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
Assignments are due end-of-day in the [Anywhere on Earth (AoE)](https://time.is/Anywhere_on_Earth) time zone for the posted due date. Before March 10, Mountain Time is 5 hours behind AoE; after March 10, Mountain is 6 hours behind AoE. If an assignment is due end-of-day March 8 AoE, then it is due March 9, 4:59 AM Mountain Time. If it is due end-of-day March 11 AoE, then it is due March 12, 5:59 AM Mountain Time.

Assignments can be submitted up to 48 hours after the deadline but will receive a late penalty. All late lab reports will be penalized unless you use a late pass. Every student is granted a single late pass which can be used to remove the late submission penalty for a lab report. Late passes can only be used with lab reports and not the research project.

Time | Penalty
--- | ---
<= 24 hours | 25%
<= 48 hours | 50%
> 48 hours | 100% (no credit)

## Academic Misconduct
Academic integrity is critical in education and scientific research.

Please contact the instructor immediately if you believe you have mistakenly acted in a way that could be considered academic misconduct. The instructor can help you determine if a violation has occurred and then appropriately manage any violation.

If the instructor discovers academic misconduct on their own, it will be reported to the Dean of Students.

All students should be familiar with the [Code of Student Conduct](https://www.montana.edu/policy/student_conduct/). This document defines academic misconduct and the most pertinent sections are included below for reference.

**Cheating**—giving, using, or attempting to use unauthorized materials, information, notes, study aids, or other devices in any academic exercise including unauthorized communication of information. Examples of cheating include copying from another student's paper, receiving unauthorized assistance during a quiz, test, or examination, using books, notes, or other devices such as calculators unless authorized, acquiring without authorization copies of tests or examinations before the scheduled exercise, copying reports, laboratory work, computer programs, or files from other students.

**Plagiarism**—presenting the work of another as one's own without proper acknowledgment. Examples of plagiarism include submitting as one's own work the work of another student, a ghostwriter, or a commercial writing service, directly quoting from a source without acknowledgment, paraphrasing or summarizing another's work without acknowledging the source, or using facts, figures, graphs, charts, or information without acknowledging the source. Plagiarism may occur orally or in writing and may involve computer programs and files, research designs, distinctive figures of speech, ideas and images, or any other information that belongs to another person and is not acknowledged as such. Inadvertent or unintentional misuse or appropriation of another's work (such as relying heavily on source material that is not expressly acknowledged) is considered plagiarism. It is also considered Plagiarism when collaborating on work with the knowledge that the collaboration is not authorized or will not be reported.

**Facilitating academic misconduct**—giving assistance or attempting to assist another in the commitment of academic misconduct.
