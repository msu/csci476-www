# Lab 8: Symmetric-Key Encryption

*Adapted from SEED Labs: A Hands-on Lab for Security Education.*

<p>The learning objective of this lab is for students to get familiar with key concepts behind secret-key encryption and some common attacks on encryption.
From this lab, students will gain first-hand experience in encryption algorithms, encryption modes, padding, and initialization vectors (IV).
Moreover, students will learn how to use tools, and write programs, to encrypt and decrypt messages.</p>

<p>There are many common mistakes made by developers when using various encryption algorithms and modes.
These mistakes weaken the strength of the encryption, which can make data vulnerable.
This lab exposes students to some of these mistakes,
and gives students the opportunity to work through the process of exploiting weak encryption.</p>

<p>This lab covers the following topics:</p>

<ul>
<li>Secret-key encryption</li>
<li>Substitution cipher and frequency analysis</li>
<li>Encryption modes, IV, and padding</li>
<li>Common mistakes when using encryption algorithms</li>
</ul>

## Submission Instructions
The lab report is to help me see that you did the lab and followed the instructions. For each task, you should include a screenshot to show you completed the task. If the task asks you to write down observations, you should also include those in your lab report. For the tasks that requires you to do some thinking and find ways to exploit a program, you should write a brief description about your approach and the steps you took to get your output. This is a lab report taken from a previous offering of this course. This is a good example of how you should format your lab report: <a href="https://www.cs.montana.edu/revelle/csci476/files/SampleLabReport.pdf">Example Report</a>.

Once you are ready, submit your lab report **AS A PDF** to the corresponding Brightspace assignment item.

## Resources

<ul>
  <li>Code related to this lab can be found in <code class="language-plaintext highlighter-rouge">08_ske/</code> of our <a href="https://github.com/drone29a/csci476-code">class’s GitHub repository</a>.</li>
  <li><a href="https://www.openssl.org/docs/manmaster/">OpenSSL Cryptography and SSL/TLS Toolkit - Manuals</a></li>
  <li>Chapter 21 in the <a href="https://www.handsonsecurity.net">SEED Textbook</a>.</li>
</ul>

## Lab Tasks
<p class="subtitletext">This lab has been tested on the pre-built SEED VM (Ubuntu 20.04 VM).</p>

### Task 1: Breaking a Substitution Cipher

<b>You will find files for this lab inside the <tt>/08-ske</tt> folder.</b> In this task, you are given a cipher-text (`ciphertext.txt`) that is encrypted using a monoalphabetic cipher; namely, each letter in the original text is replaced by another letter, where the replacement does not vary (i.e., a letter is always replaced by the same letter during the encryption). Your task is to find out the original text using frequency analysis. You may assume that the original text is an article written in the English language.

You should use frequency analysis, just like we did in class. There is a <tt>freq_counter.py</tt> in the course repo that will print out the most frequent 1-grams, 2-grams, and 3-grams. You should use the <tt> tr</tt> command to decode the cipher. For example, in the following, we replace letters a, e, and t in `in.txt` with letters X, G, E, respectively; the results are saved in `out.txt`.

<tt>tr 'aet' 'XGE' < ciphertext.txt > out.txt</tt>

### Task 2: Encryption Ciphers and Modes

<p>In this task, you will experiment with various encryption algorithms and modes.</p>

<p>You can use the following <code class="language-plaintext highlighter-rouge">openssl enc</code> command to encrypt/decrypt a file.</p>

<div class="language-bash highlighter-rouge"><div class="highlight"><pre class="highlight"><code><span class="nv">$ </span>openssl enc <span class="nt">-CIPHERTYPE</span> <span class="nt">-e</span> <span class="nt">-in</span> plain.txt <span class="nt">-out</span> cipher.bin <span class="nt">-K</span> KEY <span class="nt">-iv</span> IV <span class="nt">-p</span>

<span class="c"># Summary of common `openssl enc` options:</span>
<span class="c"># -in &lt;file&gt;     input file</span>
<span class="c"># -out &lt;file&gt;    output file</span>
<span class="c"># -e             encrypt</span>
<span class="c"># -d             decrypt</span>
<span class="c"># -K             the key (in hex format) must follow this option</span>
<span class="c"># -iv            the IV (in hex format) must follow this option</span>
<span class="c"># -[pP]          print the iv/key (then exit if -P)</span>
</code></pre></div></div>

<p>To view the manual pages, type <code class="language-plaintext highlighter-rouge">man openssl</code> and <code class="language-plaintext highlighter-rouge">man openssl-enc</code>.</p>

You will substitute `CIPHERTYPE` with a specific cipher type, such as `aes-128-cbc`, `aes-128-cfb`, `aes-128-ofb`, etc.

<p>You also need to replace <code class="language-plaintext highlighter-rouge">KEY</code> and <code class="language-plaintext highlighter-rouge">IV</code> with the key and initialization vector, respectively.</p>

<p><em><strong>Your task</strong></em> is to use the above <code class="language-plaintext highlighter-rouge">openssl enc</code> command to encrypt data using at least 3 different ciphers.</p>

### Task 3: Comparing Encryption Modes

<p>In the supplied files, <a href="https://github.com/drone29a/csci476-code/blob/master/06_ske/pic_original.bmp"><code class="language-plaintext highlighter-rouge">pic_original.bmp</code></a> is a simple picture
in the <a href="https://en.wikipedia.org/wiki/BMP_file_format">BMP file format</a>.</p>

<p>We would like to encrypt this picture so that anyone without the encryption key is unable to know what the file contains.</p>

#### Task 3.1

<p>In this task, you must encrypt the file using the ECB (Electronic Code Book) and CBC (Cipher Block Chaining) modes, and then do the following:</p>

<ol>
  <li>
    <p>Since this encrypted picture is in fact a picture, please start by trying to view the encrypted picture as any other picture.
Feel free to use your favorite picture viewing software.
Note, however, that for a properly-formatted <code class="language-plaintext highlighter-rouge">.bmp</code> file, the first 54 bytes must contain the header information about the picture;
because the image is in fact encrypted, we have to set the file header correctly so that the encrypted file will be recognized as a legitimate <code class="language-plaintext highlighter-rouge">.bmp</code> file.
To achieve this, we must replace the header of the encrypted picture with that of the original picture.</p>

    <p>To make this change we can you could, for example, use the <code class="language-plaintext highlighter-rouge">bless</code> hex editor tool (already installed on our VM) to directly modify binary files.
(In general you are free to use <a href="https://www.tecmint.com/best-hex-editors-for-linux/">any hex editor you like</a>.)
Alternatively, we can also use the following commands to extract the <strong>header</strong> from <code class="language-plaintext highlighter-rouge">p1.bmp</code>, the <strong>body</strong> (data) from <code class="language-plaintext highlighter-rouge">p2.bmp</code> (starting from offset 55 to the end of the file),
and then combine the header and body together into a new file (<code class="language-plaintext highlighter-rouge">new.bmp</code>).</p>

    <div class="language-bash highlighter-rouge"><div class="highlight"><pre class="highlight"><code> <span class="nv">$ </span><span class="nb">head</span> <span class="nt">-c</span> 54 p1.bmp  <span class="o">&gt;</span> header
 <span class="nv">$ </span><span class="nb">tail</span> <span class="nt">-c</span> +55 p2.bmp <span class="o">&gt;</span> body
 <span class="nv">$ </span><span class="nb">cat </span>header body <span class="o">&gt;</span> new.bmp
</code></pre></div>    </div>
  </li>
  <li>
    <p>Display the encrypted picture using a picture viewing program (we have an image viewer program called <code class="language-plaintext highlighter-rouge">eog</code> on the SEED VM).
Can you derive any useful information about the original picture from simply viewing the encrypted picture?
Please explain your observations.</p>
  </li>
</ol>

#### Task 3.2

<p>Now, select a picture of your choice, repeat the experiment above, and report your process and observations. You should use another BMP file for this task. </p>

### Task 4: Padding

<p>For block ciphers, when the size of a plaintext is not a multiple of the block size, padding may be required.
The <a href="https://www.cryptosys.net/pki/manpki/pki_paddingschemes.html">PKCS#5 padding scheme</a> is widely used by many block ciphers.
We will conduct the following experiments to understand how this type of padding works.</p>

#### Task 4.1

<p>Create three files, which contain 5 bytes, 10 bytes, and 16 bytes, respectively.
We can use the following command to create such files.
The following example creates a file <code class="language-plaintext highlighter-rouge">f1.txt</code> with length 5 (note that, without the <code class="language-plaintext highlighter-rouge">-n</code> option, the length will be 6, because a newline character will be added by <code class="language-plaintext highlighter-rouge">echo</code>):</p>

<div class="language-bash highlighter-rouge"><div class="highlight"><pre class="highlight"><code><span class="nv">$ </span><span class="nb">echo</span> <span class="nt">-n</span> <span class="s2">"12345"</span> <span class="o">&gt;</span> f1.txt
</code></pre></div></div>

<p>Then use <code class="language-plaintext highlighter-rouge">openssl enc -aes-128-cbc -e</code> to encrypt these three files using 128-bit AES with CBC mode.</p>

<p><em>Please describe the size of the encrypted files.</em></p>

<p>It is interested to examine what is added as padding during encryption.
To achieve this goal, we will decrypt these files you created above using <code class="language-plaintext highlighter-rouge">openssl enc -aes-128-cbc -d</code>.
Unfortunately, decryption will automatically remove any padding by default, making it impossible for us to examine the padding.
However, the command does have an option called <code class="language-plaintext highlighter-rouge">-nopad</code>, which disables the step that attempts to remove padding.
By looking at the resulting decrypted data, we can then see what data are used in the padding.
Please use this technique to figure out what padding values are added to the three files.</p>

<p>It should be noted that padding data may not be printable, so you need to use a hex tool to display the content.
The following example shows how to display a file in the hex format:</p>

<div class="language-plaintext highlighter-rouge"><div class="highlight"><pre class="highlight"><code>$ hexdump -C p1.txt
00000000  31 32 33 34 35 36 37 38  39 49 4a 4b 4c 0a   |123456789IJKL.|
$ xxd p1.txt
00000000: 3132 3334 3536 3738 3949 4a4b 4c0a            123456789IJKL.
</code></pre></div></div>

#### Task 4.2

<p>Please repeat the previous task for each of the following modes of operation using the <code class="language-plaintext highlighter-rouge">aes</code> cipher with 128-bit keys: ECB, CFB, OFB.</p>

<p>Please report which modes have padding and which ones do not.
</p>


### Task 5: Common Mistakes with IVs

<p>Most of the encryption modes require an Initialization Vector (IV).
Properties of an IV depend on the cryptographic scheme used.
If we are not careful in selecting IVs,
<em>the encrypted data may not be secure, even though we are using a secure encryption algorithm and mode!</em>
The objective of this task is to help students understand some of the problems that arise if an IV is not chosen properly.
<!-- The detailed guidelines for this task is provided in Chapter 21.5 of the SEED book. --></p>

#### Task 5.1: Uniqueness of the IV

<p>A basic requirement for the IV is <strong><em>uniqueness</em></strong>, which means that no IV may be reused under the same key.
To understand why, please encrypt the same plaintext using (1) two different IVs, and (2) the same IV.
Please describe your observations and explain why the IV needs to be unique.</p>

#### Task 5.2: Known-plaintext Attack

<p>One may argue that if the <em>plaintext</em> does not repeat, using the same IV (and key) is safe.
In this task we will investigate this matter.</p>

<blockquote>
  <p>The attack used in this experiment is known as the <em><strong>known-plaintext attack</strong></em>,
which is an attack model for cryptanalysis where the attacker has access to both the plaintext and its encrypted version (ciphertext).
If this situation can lead to the revealing of further secret information, the encryption scheme is not considered to be secure.</p>
</blockquote>

<p>In this task we will specifically look at the <a href="https://en.wikipedia.org/wiki/Block_cipher_mode_of_operation#Output_feedback_(OFB)">Output Feedback (OFB) mode</a>.</p>

<p>Assume that the attacker gets hold of a plaintext (\(P_1\)) and a ciphertext (\(C_1\)).</p>

<p><strong>Question:</strong> <em>Can they decrypt other (different) encrypted messages if the same IV is always used?</em></p>

<p>To examine whether this is possible,
assume you are given the following information.
Please try to figure out the actual content of \(P_2\) based on \(C_2\), \(P_1\), and \(C_1\).</p>

```
Plaintext  (P_1): This is a known message!
Ciphertext (C_1): a469b1c502c1cab966965e50425438e1bb1b5f9037a4c159
```

```
Plaintext  (P_2): (unknown to you)
Ciphertext (C_2): bf73bcd3509299d566c35b5d450337e1bb175f903fafc159
```

<p><em><strong>Hint:</strong></em>
You may find it useful to have a tool that can help you XOR some values in this task.
You are free to use whatever tool you want. A convenient option is this web-based <a href="https://xor.pw">XOR calculator</a>.
