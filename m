Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946526;
	b=lN2cQJqUIqb/0c9verxKlcDDHfJGirlCNHE3XG1Ov+6rsuwtJIY75MfSNRVN/UjlNOgx
	 WV7ih5+XtTamA8drBvhmDtTzJFilZXRPaPNNVjVTq6BUl2ZOmS55qFA67yYNQrGlrPFy0
	 1cYzSdrTF0+fYsRDDePTszIF2fBGsSBXBmYi+ZuAfUvRMUIFQ8DMMxWmU1Ra2IUv7Bs2f
	 IAxjDgnearoFgNj6L7cNG8L781DIqFSUTc+jhOvozj3C8rIl+bY2iTI79dvpSEku4gH9C
	 4bmfuFM0yW4kz4jFt81P/toeWVTL+GyO0glcCF7wt0WMUbIWX4QKs7nR5WCitHHEyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946526;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UMdfwzQe0HNQcKjdt6DsMzWXJfr57ot3DVdaoxDPihs=;
	b=JBDeoZIo3UWT2ZYjQI7RjAGDrby84/qUQYaqb2uYe0YtdWf3e2xEoYpSz8IfH/mKOsc8
	 +/B0NGaf9s6vvAYU450IzTOQG8iP5fxFrE4xAGtsjdOQrDf4zTZrIWosgWASxrmeu4yyt
	 LAIlGnKZPoAjfAWVMtXhsa9HKGW/jSB0CUrflsJJcloYeDQtWSqv7CXE89IGFKCdvefFo
	 aoSfOX8f2nwOqJdIHTWHGyEAyhC49vdbYDthAVzbM5ANrbZXLmuR8ijFvFwWmRRhcvLAQ
	 0p8SN4lQyTQESyB2KglZBFVdZwNZFxl7A7+LKhcuPUEYJAuaTEr8P/YaqNy2bev2XtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqJvW4RS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E701606A32F
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 23:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqJvW4RS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78A51F00A1F;
	Thu, 10 Dec 2026 23:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946526;
	bh=UMdfwzQe0HNQcKjdt6DsMzWXJfr57ot3DVdaoxDPihs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jqJvW4RSBXdXwkdq3amEmSk/gfzxkkFxIzVKWfOqRdywe3mYKfQexeeFB36i4KHnn
	 1P3KZFfS2Y5xXbzeoNrMYUeou61GPli+ZX6s22ZfQc/3yZU7Kw85cEpBnTXgHzeL0j
	 L1LLStZB+Inwz3IpWmFP+Ck2/Kv1CQ5skg5kzb4WCdJqEJ6EUwxTFGmDvapP0OtGBM
	 vx2euYLx4rwjwWRqbupGYgnQlBkPJMi41l0iHwd2wdfUET7MJ0gKJLAO3gqB6T7cUs
	 jto7Pv3nGn5anh51XNxEIhmiCnVmgxSpBGkUBkS9SeTc+qIREwwFijM39NTUdKwAMk
	 zIpAqoSW0/3eA==
Subject:
 Re: [PATCH mptcp-next v9 2/2] selftests/bpf: add MPTCP subflow test support
From: netdev-bot+sashiko@kernel.org
To: kalpan.jani@mpiricsoftware.com
Cc: mptcp@lists.linux.dev, shardul.b@mpiricsoftware.com, janak@mpiric.us,
 kalpanjani009@gmail.com, kuba@kernel.org
Date: Thu, 10 Dec 2026 23:48:45 +0000
Message-ID: <179694652548.3145.5654877282970752@kernel.org>
In-Reply-To: <20261209100009.1798191-3-kalpan.jani@mpiricsoftware.com>
References: <20261209100009.1798191-3-kalpan.jani@mpiricsoftware.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The subject "selftests/bpf: add MPTCP subflow test support"
  and the paragraph "Add declarations for the MPTCP subflow iterator…
- [Low] The commit message describes the rewrite of bpf_burst_get_send()
  in tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c as a change in…
- [Low] The commit message has no Signed-off-by: trailer.
- [Low] In bpf_burst_get_send(), the patch removes the send_info[]
  initialisation loop but leaves the comment '/* pick the subflow with…

--

selftests/bpf: add MPTCP subflow test support

This commit adds extern declarations for the MPTCP subflow iterator kfuncs
to progs/mptcp_bpf.h. It also rewrites bpf_burst_get_send() in
mptcp_bpf_burst.c so the best active and backup subflows are kept in
separate local variables instead of the send_info[] array.

> selftests/bpf: add MPTCP subflow test support
>
> Add declarations for the MPTCP subflow iterator kfuncs to the BPF
> selftest header.
>
> Update the burst scheduler test to track the best active and backup
> subflows independently. Prefer an active subflow when available and
> select the best backup subflow only when no active subflow exists.

[Severity: Low]
The commit message has no Signed-off-by: trailer. Could one be added, as
Documentation/process/submitting-patches.rst requires?

> diff --git a/tools/testing/selftests/bpf/progs/mptcp_bpf.h b/tools/testing/selftests/bpf/progs/mptcp_bpf.h
> index de450b2eaf0fd..fae31ecc10fb1 100644
> --- a/tools/testing/selftests/bpf/progs/mptcp_bpf.h
> +++ b/tools/testing/selftests/bpf/progs/mptcp_bpf.h
> @@ -49,4 +49,15 @@ bpf_mptcp_subflow_tcp_sock(const struct mptcp_subflow_context *subflow) __ksym;
>  extern void mptcp_subflow_set_scheduled(struct mptcp_subflow_context *subflow,
>  					bool scheduled) __ksym;
>  
> +/* MPTCP subflow iterator kfuncs */
> +extern int
> +bpf_iter_mptcp_subflow_new(struct bpf_iter_mptcp_subflow *it,
> +			   struct sock *sk) __ksym;
> +
> +extern struct mptcp_subflow_context *
> +bpf_iter_mptcp_subflow_next(struct bpf_iter_mptcp_subflow *it) __ksym;
> +
> +extern void
> +bpf_iter_mptcp_subflow_destroy(struct bpf_iter_mptcp_subflow *it) __ksym;
> +

[Severity: Medium]
Are these declarations needed? These five programs already use
bpf_for_each(mptcp_subflow, ...) without them:

  mptcp_bpf_burst.c
  mptcp_bpf_bkup.c
  mptcp_bpf_first.c
  mptcp_bpf_red.c
  mptcp_bpf_rr.c

That macro expands to bpf_iter_mptcp_subflow_new/next/destroy. The
prototypes already come from vmlinux.h. bpftool emits them there, inside
the #ifndef BPF_NO_KFUNC_PROTOTYPES block written by dump_btf_kfuncs() in
tools/bpf/bpftool/btf.c.

So the subject "add MPTCP subflow test support" seems to promise a new
test or capability that the patch doesn't add. If the externs are needed
for a specific case, such as a vmlinux.h built without kfunc prototypes,
could the commit message say so?

The header change also has nothing to do with the burst scheduler
rewrite. Would it make sense to split them into separate commits?

> diff --git a/tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c b/tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c
> index 3d512b0efe6f7..3d4ce0b4cce89 100644
> --- a/tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c
> +++ b/tools/testing/selftests/bpf/progs/mptcp_bpf_burst.c

[ ... ]

> @@ -61,19 +52,18 @@ void BPF_PROG(mptcp_sched_burst_release, struct mptcp_sock *msk)
>  SEC("struct_ops")
>  int BPF_PROG(bpf_burst_get_send, struct mptcp_sock *msk)
>  {

[ ... ]

>  	/* pick the subflow with the lower wmem/wspace ratio */
> -	for (i = 0; i < SSK_MODE_MAX; ++i) {
> -		send_info[i].subflow = NULL;
> -		send_info[i].linger_time = -1;
> -	}
>  
>  	bpf_for_each(mptcp_subflow, subflow, sk) {

[Severity: Low]
This isn't a bug, but now that the initialisation loop is gone, a blank
line separates this comment from the bpf_for_each() loop it describes.
Could the blank line be removed so the comment sits directly above the
loop?

> @@ -93,18 +83,25 @@ int BPF_PROG(bpf_burst_get_send, struct mptcp_sock *msk)
>  		}
>  
>  		linger_time = div_u64((__u64)ssk->sk_wmem_queued << 32, pace);
> -		if (linger_time < send_info[backup].linger_time) {
> -			send_info[backup].subflow = subflow;
> -			send_info[backup].linger_time = linger_time;
> +		if (backup) {
> +			if (linger_time < backup_linger_time) {
> +				backup_subflow = subflow;
> +				backup_linger_time = linger_time;
> +			}
> +		} else {
> +			if (linger_time < active_linger_time) {
> +				active_subflow = subflow;
> +				active_linger_time = linger_time;
> +			}
>  		}
>  	}
>  	mptcp_set_timeout(sk);
>  
>  	/* pick the best backup if no other subflow is active */
>  	if (!nr_active)
> -		send_info[SSK_MODE_ACTIVE].subflow = send_info[SSK_MODE_BACKUP].subflow;
> +		active_subflow = backup_subflow;

[Severity: Low]
The commit message says:

  Update the burst scheduler test to track the best active and backup
  subflows independently. Prefer an active subflow when available and
  select the best backup subflow only when no active subflow exists.

Is this describing a change in behaviour? The removed code in
bpf_burst_get_send() already did this.

send_info[] was indexed by the bool backup (0 for active, 1 for backup).
Each slot started as NULL with a linger_time of -1. The same
linger_time < send_info[backup].linger_time check picked the minimum for
each mode, and the fallback was the same:

    if (!nr_active)
        send_info[SSK_MODE_ACTIVE].subflow = send_info[SSK_MODE_BACKUP].subflow;

The new code keeps the same initial values, comparisons, nr_active
counting, pace == 0 skip and fallback. It looks like it picks the same
subflow for every input.

Could the commit message describe this as a refactor with no functional
change, and say why it is needed? For example, does the verifier have
trouble with the variable-indexed stack array?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209100009.1798191-1-kalpan.jani%40mpiricsoftware.com
