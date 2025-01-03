# Lab 1: setuid Programs & Environment Variables Lab

*Adapted from SEED Labs: A Hands-on Lab for Security Education.*

The learning objective of this lab is for students to understand how
environment variables affect program and system behaviors. Environment
variables are a set of dynamic named values that can affect the way
running processes will behave on a computer. They are used by most
operating systems since they were introduced into Unix in 1979. Although
environment variables affect program behaviors, how they achieve that is
not well understood by many programmers. As a result, if a program uses
environment variables, but the programmer does not know that they are
used, the program may have vulnerabilities.

In this lab, students will understand how environment variables work,
how they are propagated from parent process to child, and how they
affect system/program behaviors. We are particularly interested in how
environment variables affect the behavior of Set-UID programs, which
are usually privileged programs. This lab covers the following topics:

- Environment variables
- Set-UID programs
- How to securely invoke external programs
- The dynamic linker/loader

## Submission Instructions
The lab report is to help me see that you did the lab and followed the instructions. For each task, you should include a screenshot to show you completed the task. If the task asks you to write down observations, you should also include those in your lab report. For the tasks that requires you to do some thinking and find ways to exploit a program, you should write a brief description about your approach and the steps you took to get your output. This is a lab report taken from a previous offering of this course. This is a good example of how you should format your lab report: <a href="https://www.cs.montana.edu/revelle/csci476/files/SampleLabReport.pdf">Example Report</a>.

Once you are ready, submit your lab report **AS A PDF** to the corresponding Brightspace assignment item.

## Resources

- Code related to this lab can be found in our [class’s GitHub repository](https://github.com/drone29a/csci476-code). Specifically, see <code class="language-plaintext highlighter-rouge">01_envvars_setuid/</code>.
- Chapters 1 &amp; 2 in the <a href="https://www.handsonsecurity.net">SEED Textbook</a>.
- A related <a href="https://www.handsonsecurity.net/video.html">video lecture</a> (Udemy course) recorded by Kevin Du.
- <a href="https://seedsecuritylabs.org/Labs_16.04/Software/Environment_Variable_and_SetUID/files/setuid.pdf">Checklist for Security of Setuid Programs</a>
- <a href="http://www.cis.syr.edu/%7Ewedu/minix/projects/setuid_paper.pdf">Setuid Demystified</a>, Chen et al.
- <a href="http://nob.cs.ucdavis.edu/%7Ebishop/secprog/1987-sproglogin.pdf">How to write a Setuid program</a>, Matt Bishop.

## Lab Tasks

This lab has been tested on the pre-built SEED VM (Ubuntu 20.04 VM).

### Task 1: Manipulating Environment Variables

#### Task 1.1
Use the `printenv` or <code class="language-plaintext highlighter-rouge">env</code> command to print out the environment
variables. If you are interested in viewing particular environment
variables, such as <code class="language-plaintext highlighter-rouge">PWD</code>, you can use <code class="language-plaintext highlighter-rouge">printenv PWD</code> or <code class="language-plaintext highlighter-rouge">env | grep PWD</code>.

#### Task 1.2
Use <code class="language-plaintext highlighter-rouge">export</code> and <code class="language-plaintext highlighter-rouge">unset</code> to set or unset environment variables. Please show that you can set your own environment variables using <code>export</code>

### Task 2: Passing Environment Variables (Parent -&gt; Child)

In this task, we study how a child process gets its environment
variables from its parent. In Unix, <code class="language-plaintext highlighter-rouge">fork()</code> creates a new process by
duplicating the calling process. The new process, referred to as the
<strong>child</strong>, is an exact duplicate of the calling process, referred to as the
<strong>parent</strong>; however, several things are not inherited by the child (please
see the manual of <code class="language-plaintext highlighter-rouge">fork()</code> by typing the following command: <code class="language-plaintext highlighter-rouge">man fork</code>).
In this task, we would like to know whether the parent’s environment
variables are inherited by the child process or not.

#### Task 2.1
Please compile and run the following program, and describe your observations. You should save the output of this program to a new file ( <code>./myprintenv > out1</code>)

NOTE: This source file is also in the lab GitHub repo that you cloned, <code>myprintenv.c</code>

<script src="https://emgithub.com/embed-v2.js?target=https%3A%2F%2Fgithub.com%2Fdrone29a%2Fcsci476-code%2Fblob%2Fmaster%2F01_envvars_setuid%2Fmyprintenv.c&style=default&type=code&showBorder=on&showLineNumbers=on&showFileMeta=on&showFullPath=on&showCopy=on"></script>

#### Task 2.2

Now comment out the <code class="language-plaintext highlighter-rouge">printenv()</code> statement in the “child process” case,
and uncomment the <code class="language-plaintext highlighter-rouge">printenv()</code> statement in the “parent process” case.
Compile and run the code again, and describe your
observation. Save the output in another file (e.g., <code><code>./myprintenv > out2</code></code>).

#### Task 2.3
Compare the difference of these two files using the <code class="language-plaintext highlighter-rouge">diff</code> command. To compare the two outputs with <code>diff</code>, run the command <code> diff out1 out2</code>
Please draw your conclusions.

If you see no ouput running the `diff` command, that is a valid answer. What does no output from `diff` mean?

### Task 3: Environment Variables and Set-UID Programs

Set-UID is an important security mechanism in Unix operating systems.
When a Set-UID program runs, it assumes the owner’s privileges. For
example, if the program’s owner is root, when any user runs this program the program gains root privileges during its execution. Set-UID has a practical purpose, but since it can escalate user privileges it is a risk. Although the functionality of Set-UID programs is fixed by the program author, not by users running the program, **users can indeed affect the behavior via environment variables**.

To understand how Set-UID programs can be affected, let us first figure out whether
environment variables are inherited by a Set-UID program’s process
from the user’s process.

#### Task 3.1
Use the following program that can print out all the environment variables in the current process.
Verify that your implementation correctly prints the environment variables.

<!-- https://emgithub.com -->

<script src="https://emgithub.com/embed-v2.js?target=https%3A%2F%2Fgithub.com%2Fdrone29a%2Fcsci476-code%2Fblob%2Fmaster%2F01_envvars_setuid%2Fmyenv_environ.c&style=default&type=code&showBorder=on&showLineNumbers=on&showFileMeta=on&showFullPath=on&showCopy=on"></script>

#### Task 3.2

Compile the above program, change its ownership to <code class="language-plaintext highlighter-rouge">root</code>, and make it a Set-UID program.

<div class="language-bash highlighter-rouge"><div class="highlight"><pre class="highlight"><code><span class="nv">$ </span><span class="nb">sudo chown </span>root myenv_environ   <span class="c"># chown = (ch)ange (own)er</span>
<span class="nv">$ </span><span class="nb">sudo chmod </span>4755 myenv_environ   <span class="c"># chmod = (ch)ange file (mod)e bits</span>
</code></pre></div></div>

#### Task 3.3
In your shell (you need to be in a normal user account, not the <code class="language-plaintext highlighter-rouge">root</code> account),
use the <code class="language-plaintext highlighter-rouge">export</code> command to set the following environment variables <em>(<strong>NOTE:</strong> they may exist already!)</em>:

- <code class="language-plaintext highlighter-rouge">PATH</code> <em>— prepend the current directory symbol to <code class="language-plaintext highlighter-rouge">PATH</code></em>
- <code class="language-plaintext highlighter-rouge">LD_LIBRARY_PATH</code> <em>— prepend the current directory symbol to <code class="language-plaintext highlighter-rouge">LD_LIBRARY_PATH</code></em>
- <code class="language-plaintext highlighter-rouge">TASK5</code>  <em>— this is a non-standard variable; define this however you want</em>


After you have exported the above environment variables into the user’s shell environment, run the Set-UID program from Task 3.2 in your shell. After you type the
name of the program in your shell, the shell forks a child process, and uses the child process to run the program.

Please check whether all the
environment variables you set in the shell process (parent) are inherited in the Set-UID child process. Describe your observations. If there are any surprises to you, describe them.

### Task 4: Exploiting a Set-UID Program with the <code>system()</code>function

<div class="card bg-secondary border-primary">
  <div class="card-body">
    <h4 class="card-title">Before you proceed... Disable shell countermeasures</h4>
    <h6 class="card-subtitle mb-2 text-muted">An important change is needed to circumvent shell countermeasures</h6>

    <p>The <code class="language-plaintext highlighter-rouge">system(cmd)</code> function executes the <code class="language-plaintext highlighter-rouge">/bin/sh</code> program first, and then asks this shell program to run the <code class="language-plaintext highlighter-rouge">cmd</code> command.
In Ubuntu 20.04 (and several versions before), <code class="language-plaintext highlighter-rouge">/bin/sh</code> is actually a symbolic link pointing to <code class="language-plaintext highlighter-rouge">/bin/bash</code>.
This shell program has a countermeasure that prevents itself from being executed in a Set-UID process.
Basically, if <code class="language-plaintext highlighter-rouge">bash</code> detects that it is executed in a Set-UID process, it immediately changes the effective user ID to the process’s real user ID, essentially dropping its privileges.</p>

    <p>Since our victim program is a Set-UID program, the countermeasure in <code class="language-plaintext highlighter-rouge">/bin/bash</code> can prevent our attack.
To see how our attack works without such a countermeasure, we will link <code class="language-plaintext highlighter-rouge">/bin/sh</code> to another shell that does not have such a countermeasure.
There is another shell program called <code class="language-plaintext highlighter-rouge">zsh</code> in our Ubuntu 20.04 VM.
Use the following commands to link <code class="language-plaintext highlighter-rouge">/bin/sh</code> to <code class="language-plaintext highlighter-rouge">/bin/zsh</code>, and to reset <code class="language-plaintext highlighter-rouge">/bin/sh</code> to <code class="language-plaintext highlighter-rouge">/bin/bash</code>, respectively:</p>

<div class="language-bash highlighter-rouge"><div class="highlight"><pre class="highlight"><code><span class="nv">$ </span><span class="nb">sudo ln</span> <span class="nt">-sf</span> /bin/zsh /bin/sh   <span class="c"># set shell to zsh - zsh has no set-uid countermeasure</span>
<span class="nv">$ </span><span class="nb">sudo ln</span> <span class="nt">-sf</span> /bin/bash /bin/sh  <span class="c"># set shell to bash - bash has a set-uid countermeasure</span>
</code></pre></div>    </div>

  </div>
</div>

Although <code>system()</code> and <code>execve()</code> can both be used to run new programs, <code>system()</code> can be dangerous when used in a privileged program, such as Set-UID programs. We have seen how the `PATH` environment
variable affect the behavior of system(), because the variable affects how the shell works. `execve()` does not have the problem, because it does not invoke shell.

Invoking shell has another dangerous consequence, and this time, it has nothing to do with environment variables. Consider the following scenario.
Bob works for an auditing agency, and he needs to investigate a company for a suspected fraud. For the investigation purpose, Bob needs to be able to read all the files in the company’s Unix system. However, to protect the integrity of the system, Bob should not be able to modify any file. To achieve this
goal, Vince, the superuser of the system, wrote a special set-root-uid program (see below), and then gave the
executable permission to Bob.

This program requires Bob to type a file name at the command line, and then
it will run <code>/bin/cat</code> to display the specified file. Since the program is running as a root, it can display any file Bob specifies. However, since the program has no write operations, Vince is believes that Bob cannot use this special program to modify any file.

<script src="https://emgithub.com/embed-v2.js?target=https%3A%2F%2Fgithub.com%2Fdrone29a%2Fcsci476-code%2Fblob%2Fmaster%2F01_envvars_setuid%2Fcatall.c&style=default&type=code&showBorder=on&showLineNumbers=on&showFileMeta=on&showFullPath=on&showCopy=on"></script>

#### Task 4.1
Compile the above program, make it a root-owned Set-UID program. The program will use `system()` to invoke the command. If you were Bob, can you compromise the integrity of the system? For example, can you remove a file that is not writable to you?

#### Task 4.2
Comment out the `system(command)` statement, and uncomment the `execve()` statement;
the program will use `execve()` to invoke the command. Compile the program, and make it a root-owned
Set-UID. Do your attacks in Step 1 still work? Please describe and explain your observations.

### Task 5: <code class="language-plaintext highlighter-rouge">PATH</code> and Set-UID Programs

In this task, we study how Set-UID programs deal with environment variables.
Specifically, we examine the `PATH` environment variable and its potential impact on Set-UID programs.

Since `system()` runs external programs by invoking a shell, it is susceptible to an [untrusted search path](https://cwe.mitre.org/data/definitions/426.html) attack by the modification of environment variables. For example, the `PATH` environment variable is used to find program executables from a shell. If the attack is successful against a Set-UID program that uses `system()`, this can lead to executing an attacker-controlled program executable with root privileges.

In `bash` (the Bourne Again SHell), you can change the `PATH` environment variable and prepend a directory, `/home/aws.admin` to the list in the following way:

<pre><code class="language-bash">$ export PATH=/home/aws.admin:$PATH</code></pre>

The Set-UID program below is supposed to execute the <code class="language-plaintext highlighter-rouge">/bin/ls</code>
command; however, the programmer only uses the relative path for the
<code class="language-plaintext highlighter-rouge">ls</code> command, rather than the absolute path:

<script src="https://emgithub.com/embed-v2.js?target=https%3A%2F%2Fgithub.com%2Fdrone29a%2Fcsci476-code%2Fblob%2Fmaster%2F01_envvars_setuid%2Fls_vuln.c&style=default&type=code&showBorder=on&showLineNumbers=on&showFileMeta=on&showFullPath=on&showCopy=on"></script>

Please compile the above program, change its owner to <code class="language-plaintext highlighter-rouge">root</code>, and make it a Set-UID program.

Can you make this Set-UID program run your code (e.g., code that launches a new shell) instead of <code class="language-plaintext highlighter-rouge">/bin/ls</code>?

If you can, is your code running with root privileges? Describe and explain your observations.

### Task 6: <code class="language-plaintext highlighter-rouge">LD_PRELOAD</code> and Set-UID Programs

In this task, we study how Set-UID programs deal with environment variables.
Specifically, we examine the `LD_PRELOAD` environment variable and its potential impact on Set-UID programs.
Several environment variables, including `LD_PRELOAD`, `LD_LIBRARY_PATH`, and others with the `LD_` prefix influence the behavior of the dynamic linker/loader.
A dynamic linker/loader is the part of an operating system (OS) that loads an executable from persistent storage to RAM, and
links the shared libraries needed by the executable at run time.

In Linux, <code class="language-plaintext highlighter-rouge">ld.so</code> or <code class="language-plaintext highlighter-rouge">ld-linux.so</code>, are the dynamic linker/loader
(<code class="language-plaintext highlighter-rouge">ld-linux.so</code> supports ELF, which is a common file format for executables today).
Among the environment variables that affect the behavior of the dynamic linker/loader, <code class="language-plaintext highlighter-rouge">LD_LIBRARY_PATH</code> and <code class="language-plaintext highlighter-rouge">LD_PRELOAD</code> are the two that we are concerned in this lab.
In Linux,
<code class="language-plaintext highlighter-rouge">LD_LIBRARY_PATH</code> is a colon-separated set of directories where libraries should be searched for first, before the standard set of directories.
<code class="language-plaintext highlighter-rouge">LD_PRELOAD</code> specifies a list of additional, user-specified, shared libraries to be loaded before all others.
In this task, we will only focus on <code class="language-plaintext highlighter-rouge">LD_PRELOAD</code>.

#### Task 6.1

First, we will see how these environment variables influence the behavior of the dynamic linker/loader when running a normal program.
Please follow these steps:

1. Let us build a dynamically linked library.
Create the following program, and name it `mylib.c`.
This program basically overrides the `sleep()` function
 in `libc`:

    <div class="language-c highlighter-rouge"><div class="highlight"><pre class="highlight"><code> <span class="cp">#include &lt;stdio.h&gt;
</span> <span class="kt">void</span> <span class="nf">sleep</span> <span class="p">(</span><span class="kt">int</span> <span class="n">s</span><span class="p">)</span>
 <span class="p">{</span>
   <span class="cm">/* If this is invoked by a privileged program, you can do damages here! */</span>
   <span class="n">printf</span><span class="p">(</span><span class="s">"I am not sleeping!</span><span class="se">\n</span><span class="s">"</span><span class="p">);</span>
 <span class="p">}</span>
</code></pre></div>    </div>

2. <p>We can compile the above program using the following commands
   (in the <code class="language-plaintext highlighter-rouge">-lc</code> argument, the second character is the lowercase letter “L”):</p>

    <div class="language-bash highlighter-rouge"><div class="highlight"><pre class="highlight"><code><span class="nv">$ </span>gcc <span class="nt">-fPIC</span> <span class="nt">-g</span> <span class="nt">-c</span> mylib.c
<span class="nv">$ </span>gcc <span class="nt">-shared</span> <span class="nt">-o</span> libmylib.so.1.0.1 mylib.o <span class="nt">-lc</span>
</code></pre></div>    </div>

3. <p>Now, set the <code class="language-plaintext highlighter-rouge">LD_PRELOAD</code> environment variable:</p>

    <div class="language-bash highlighter-rouge"><div class="highlight"><pre class="highlight"><code><span class="nv">$ </span><span class="nb">export </span><span class="nv">LD_PRELOAD</span><span class="o">=</span>./libmylib.so.1.0.1
</code></pre></div>    </div>

4. <p>Finally, compile the following program <code class="language-plaintext highlighter-rouge">sleep_prog</code> within the same
directory as the dynamically linked library you created above (<code class="language-plaintext highlighter-rouge">libmylib.so.1.0.1</code>):</p>

<script src="https://emgithub.com/embed-v2.js?target=https%3A%2F%2Fgithub.com%2Fdrone29a%2Fcsci476-code%2Fblob%2Fmaster%2F01_envvars_setuid%2Fsleep_prog.c&style=default&type=code&showBorder=on&showLineNumbers=on&showFileMeta=on&showFullPath=on&showCopy=on"></script>


#### Task 6.2

After you have done Task 6.1, run `sleep_prog` under the following conditions, and observe what happens.

- Make `sleep_prog` a regular program, and run it as a normal user.
- Make `sleep_prog` a Set-UID root program, and run it as a normal user.
- Make `sleep_prog` a Set-UID root program, export the `LD_PRELOAD`
environment variable again in the root account and run it.

> *Hint*: You can run `sudo su` to login as root. Make sure to `exit` when you are done.

#### Task 6.3

You should be able to observe different behaviors in the scenarios
described above, even though you are running the same program. You need
to figure out what causes the difference. Environment variables play a
role here. Explain why the behaviors you observed in the previous part are different.

> *Hint*: The child process may not inherit the `LD_` environment variables.
