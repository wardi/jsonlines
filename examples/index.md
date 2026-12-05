---
layout: default
title: Examples
---

<h3>
<a name="better-than-csv" class="anchor" href="#better-than-csv"><span class="octicon octicon-link"></span></a>Better than CSV</h3>

<div class="highlight"><pre><span class="p">[</span><span class="s2">"Name"</span><span class="p">,</span> <span class="s2">"Session"</span><span class="p">,</span> <span class="s2">"Score"</span><span class="p">,</span> <span class="s2">"Completed"</span><span class="p">]</span>
<span class="p">[</span><span class="s2">"Gilbert"</span><span class="p">,</span> <span class="s2">"2013"</span><span class="p">,</span> <span class="mi">24</span><span class="p">,</span> <span class="kc">true</span><span class="p">]</span>
<span class="p">[</span><span class="s2">"Alexa"</span><span class="p">,</span> <span class="s2">"2013"</span><span class="p">,</span> <span class="mi">29</span><span class="p">,</span> <span class="kc">true</span><span class="p">]</span>
<span class="p">[</span><span class="s2">"May"</span><span class="p">,</span> <span class="s2">"2012B"</span><span class="p">,</span> <span class="mi">14</span><span class="p">,</span> <span class="kc">false</span><span class="p">]</span>
<span class="p">[</span><span class="s2">"Deloise"</span><span class="p">,</span> <span class="s2">"2012A"</span><span class="p">,</span> <span class="mi">19</span><span class="p">,</span> <span class="kc">true</span><span class="p">]</span> 
</pre></div>

CSV looks simple enough that many applications generate it with hand-written code rather than a proper
library. As a result, files often deviate from RFC 4180. Problems include incorrect quote escaping,
mishandled newlines inside quoted fields, and inconsistent delimiters (semicolons and tabs are common,
partly because some locales use the comma as a decimal mark). Parsing malformed CSV is a
frequent and often frustrating task.

Also there is no reliable way to declare a CSV file's character encoding, and the format has no type system:
every cell is just text, and an empty cell cannot be distinguished from a missing value. Consumers must
guess both the encoding and the intended data types, and the guesses can fail silently, for example by
garbling non-ASCII characters or dropping leading zeros from identifiers.

<p>JSON Lines handles tabular data cleanly and without ambiguity. Cells may use the standard JSON types.</p>

<p>The biggest missing piece is an import/export filter for popular spreadsheet programs so that non-programmers can use this format.</p>

<h3>
<a name="self-describing" class="anchor" href="#self-describing"><span class="octicon octicon-link"></span></a>Self-describing data</h3>

<div class="highlight"><pre><span class="p">{</span><span class="nt">"name"</span><span class="p">:</span> <span class="s2">"Gilbert"</span><span class="p">,</span> <span class="nt">"session"</span><span class="p">:</span> <span class="s2">"2013"</span><span class="p">,</span> <span class="nt">"score"</span><span class="p">:</span> <span class="mi">24</span><span class="p">,</span> <span class="nt">"completed"</span><span class="p">:</span> <span class="kc">true</span><span class="p">}</span>
<span class="p">{</span><span class="nt">"name"</span><span class="p">:</span> <span class="s2">"Alexa"</span><span class="p">,</span> <span class="nt">"session"</span><span class="p">:</span> <span class="s2">"2013"</span><span class="p">,</span> <span class="nt">"score"</span><span class="p">:</span> <span class="mi">29</span><span class="p">,</span> <span class="nt">"completed"</span><span class="p">:</span> <span class="kc">true</span><span class="p">}</span>
<span class="p">{</span><span class="nt">"name"</span><span class="p">:</span> <span class="s2">"May"</span><span class="p">,</span> <span class="nt">"session"</span><span class="p">:</span> <span class="s2">"2012B"</span><span class="p">,</span> <span class="nt">"score"</span><span class="p">:</span> <span class="mi">14</span><span class="p">,</span> <span class="nt">"completed"</span><span class="p">:</span> <span class="kc">false</span><span class="p">}</span>
<span class="p">{</span><span class="nt">"name"</span><span class="p">:</span> <span class="s2">"Deloise"</span><span class="p">,</span> <span class="nt">"session"</span><span class="p">:</span> <span class="s2">"2012A"</span><span class="p">,</span> <span class="nt">"score"</span><span class="p">:</span> <span class="mi">19</span><span class="p">,</span> <span class="nt">"completed"</span><span class="p">:</span> <span class="kc">true</span><span class="p">}</span> 
</pre></div>

<p>JSON Lines enables applications to read objects line-by-line, with each line fully describing a JSON object.  The example above contains the same data as the <a href="#better-than-csv">tabular example</a> above, but allows applications to split files on newline boundaries for parallel loading, and eliminates any ambiguity if fields are omitted or re-ordered.</p>

<h3>
<a name="easy-nested-data" class="anchor" href="#easy-nested-data"><span class="octicon octicon-link"></span></a>Easy Nested Data</h3>

<div class="highlight"><pre><span class="p">{</span><span class="nt">"name"</span><span class="p">:</span> <span class="s2">"Gilbert"</span><span class="p">,</span> <span class="nt">"wins"</span><span class="p">:</span> <span class="p">[[</span><span class="s2">"straight"</span><span class="p">,</span> <span class="s2">"7♣"</span><span class="p">],</span> <span class="p">[</span><span class="s2">"one pair"</span><span class="p">,</span> <span class="s2">"10♥"</span><span class="p">]]}</span>
<span class="p">{</span><span class="nt">"name"</span><span class="p">:</span> <span class="s2">"Alexa"</span><span class="p">,</span> <span class="nt">"wins"</span><span class="p">:</span> <span class="p">[[</span><span class="s2">"two pair"</span><span class="p">,</span> <span class="s2">"4♠"</span><span class="p">],</span> <span class="p">[</span><span class="s2">"two pair"</span><span class="p">,</span> <span class="s2">"9♠"</span><span class="p">]]}</span>
<span class="p">{</span><span class="nt">"name"</span><span class="p">:</span> <span class="s2">"May"</span><span class="p">,</span> <span class="nt">"wins"</span><span class="p">:</span> <span class="p">[]}</span>
<span class="p">{</span><span class="nt">"name"</span><span class="p">:</span> <span class="s2">"Deloise"</span><span class="p">,</span> <span class="nt">"wins"</span><span class="p">:</span> <span class="p">[[</span><span class="s2">"three of a kind"</span><span class="p">,</span> <span class="s2">"5♣"</span><span class="p">]]}</span>
</pre></div>


<p>JSON Lines' biggest strength is in handling lots of similar nested data structures. One <code>.jsonl</code> file is easier to work with than a directory full of XML files.</p>

<p>If you have large nested structures then reading the JSON Lines text directly isn't recommended. Use the "jq" tool to make viewing large structures easier:</p>

<div class="highlight"><pre>grep pair winning_hands.jsonl | jq .
</pre></div>

<div class="highlight"><pre><span class="p">{</span>
  <span class="nt">"name"</span><span class="p">:</span> <span class="s2">"Gilbert"</span><span class="p">,</span> 
  <span class="nt">"wins"</span><span class="p">:</span> <span class="p">[</span>
    <span class="p">[</span>
      <span class="s2">"straight"</span><span class="p">,</span> 
      <span class="s2">"7♣"</span>
    <span class="p">],</span> 
    <span class="p">[</span>
      <span class="s2">"one pair"</span><span class="p">,</span> 
      <span class="s2">"10♥"</span>
    <span class="p">]</span>
  <span class="p">]</span>
<span class="p">}</span>
<span class="p">{</span>
  <span class="nt">"name"</span><span class="p">:</span> <span class="s2">"Alexa"</span><span class="p">,</span> 
  <span class="nt">"wins"</span><span class="p">:</span> <span class="p">[</span>
    <span class="p">[</span>
      <span class="s2">"two pair"</span><span class="p">,</span> 
      <span class="s2">"4♠"</span>
    <span class="p">],</span> 
    <span class="p">[</span>
      <span class="s2">"two pair"</span><span class="p">,</span> 
      <span class="s2">"9♠"</span>
    <span class="p">]</span>
  <span class="p">]</span>
<span class="p">}</span>
</pre></div>
<hr>
