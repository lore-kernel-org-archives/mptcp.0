Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943379;
	b=RA3vzmEFzzhEQydmwqDjKFseYg409S6JzZ32Sbu18bAZCVAeIV39S1Nz+Pb7+800Q9zu
	 RGBwmohncyZWWiCPu2f1+HwZLWxGsNnAxcCylX3IuYxSM1ujZBO7ililE8Bqu4RtvhCPk
	 Xoz/2U39lEF1s0uWhdi6osiCJPZoaq79rosxoKqaHMkL7tBLrc/Rqb0HqlHW9I1Kzj5Ac
	 +XPXToIq7VAD4Hu/vTTQPq5MirSjv7JNcQypa2nhiwIeasLO2M1rXVsGPNtxDSXXMh3Fi
	 R3AxSx4QLwmrUlVvIZw2uSpDxDoSoCgkpSVWRMM340gZmWOayApb560sxJLl3ycpZxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943379;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QHWZjRAYmzkTknixUMHdeuxnwIFVAAyNig4+U4Rdzk8=;
	b=Ao8v6G9mJw+nEBeN2fWtU8k7eqKYsQvavf2GL19T3OV9tXkYCB+TXdaVKM2Cq7BCfy55
	 muAWyBI6tFXU3g356XuWnl9t4RNYFKOiSqrdOAbUTlxMMM7JQPU2rTLkAht+fveAw+9tZ
	 2GIX6L05GQj9DxIqab5HZYAjEn5Pt6KJifSRto0z+dOw0Ma/EJgZ4OsY0odMwfMBmpnc8
	 bw5hjCqjOnzV+Yjx8yO5xZGPPModXTZRXboTFXyikBnHm7naijUaQj59dMwBZfe5ao0qb
	 iiP/r1xAacmeAktTsG51yp/l2cOW3OSn/AQgcrsKEU06ax/FPUJGTAKWNRtSkOjgluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/PBu3i0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C93D606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 22:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/PBu3i0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F139E1F00A06;
	Thu, 10 Dec 2026 22:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943379;
	bh=QHWZjRAYmzkTknixUMHdeuxnwIFVAAyNig4+U4Rdzk8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I/PBu3i0WPAdrYq93y70uR4/ThXo20CwfcaDwFvMQ8BXHgqqGFGQiqqkL+zizWv/q
	 e1ULxcxA4l8/D4GjGn3o1TBtJjjmX18YgUIn3y5L3rVRPiJ5XvxeBOpltzyBNahlH6
	 c5BIgcU89DbsPSMiQbbCBW5jzdbsT1PPUyZECazMkYoG0JRbRIjjmbo10HEwGsPtnB
	 F1LCRWwYmjy4KbKl0AdbJlK5AwQ8ZpCZNQxBeVEmX/l1ZpiBhXvp52Q1cZ2CiTl0Kx
	 GTmWFakQ6R2hw1t+cA4hFtYAIuLnK7FTe+9s10JtqG3MVYLWgUIpaA4w3mfkGif/lo
	 vExBTOaQqWyeA==
Subject:
 Re: [PATCH mptcp-next v14 07/11] mptcp: handle SO_ZEROCOPY in setsockopt
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 10 Dec 2026 22:56:18 +0000
Message-ID: <179694337850.3145.15632860967741156652@kernel.org>
In-Reply-To: <02147b3c03a54149fff5c25ae377b56446fdd06a.1796808587.git.tanggeliang@kylinos.cn>
References: <02147b3c03a54149fff5c25ae377b56446fdd06a.1796808587.git.tanggeliang@kylinos.cn>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mptcp: pure-zerocopy truesize undercount for multi-page folios
- [Medium] mptcp: mptcp_pending_tail() defeats zerocopy ubuf reuse and
  skb coalescing
- [Medium] mptcp: failed sendmsg() corrupts zerocopy flag on reused ubuf

--

> diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
> --- a/net/mptcp/sockopt.c
> +++ b/net/mptcp/sockopt.c
> @@ -184,6 +184,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct mptcp_sock *msk, int optnam
>  	return 0;
>  }
>  
> +static int mptcp_setsockopt_sol_socket_zerocopy(struct mptcp_sock *msk, int val)
> +{
> +	struct mptcp_subflow_context *subflow;
> +	struct sock *sk = (struct sock *)msk;
> +
> +	if (val != 0 && val != 1)
> +		return -EINVAL;
> +
> +	lock_sock(sk);
> +	sock_valbool_flag(sk, SOCK_ZEROCOPY, val);
> +	sockopt_seq_inc(msk);
> +
> +	mptcp_for_each_subflow(msk, subflow) {
> +		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
> +		bool slow = lock_sock_fast(ssk);
> +
> +		sock_valbool_flag(ssk, SOCK_ZEROCOPY, val);
> +		subflow->setsockopt_seq = msk->setsockopt_seq;
> +		unlock_sock_fast(ssk, slow);
> +	}
> +
> +	release_sock(sk);
> +	return 0;
> +}
> +
>  static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
>  					   sockptr_t optval,
>  					   unsigned int optlen)

[Severity: Medium]
With this patch a failed MSG_ZEROCOPY sendmsg() can also corrupt the
completion of an earlier, successful one.

mptcp_sendmsg() passes tail->ubuf to msg_zerocopy_realloc(), so the
ubuf it works on may be the one already attached to the pending dfrag
of the previous call. Then:

- with MSG_FASTOPEN on an established socket, the zerocopy bit of the
  msgzc uarg is cleared before mptcp_sendmsg_fastopen(), which then
  fails with -EINVAL from __mptcp_nmpc_sk();

- when mptcp_sendmsg_zerocopy_iter() returns -EFAULT with copied == 0,
  the bit is cleared before falling back to do_copy_data_nocache(),
  which faults again on the same buffer.

Both paths reach do_error with copied == 0. There,
net_zcopy_put_abort(ubuf, true) rolls back sk_zckey and the uarg
length but leaves uarg_to_msgzc(ubuf)->zerocopy at 0. The earlier
send then gets SO_EE_CODE_ZEROCOPY_COPIED in its notification although
its data really went out zerocopy.

Only the caller's own socket is affected, but applications use that
bit to decide whether MSG_ZEROCOPY is worth using. Could the bit be
cleared only once the copy fallback has actually queued data, or be
restored on the abort path when the ubuf was reused?

[Severity: High]
Exposing SO_ZEROCOPY here makes the pure zerocopy path in
mptcp_sendmsg_frag() reachable by unprivileged users. The truesize
accounting there looks wrong for multi-page folios.

mptcp_sendmsg_zerocopy_iter() merges contiguous pages of the same folio
into a single dfrag, so dfrag->data_len can reach MAX_SKB_FRAGS *
PAGE_SIZE. When mptcp_sendmsg_frag() attaches such a slice as a new
frag (!can_coalesce) to a skb with skb_zcopy_pure() set, truesize is
forced to PAGE_SIZE. Only 4K is added to skb->truesize and
sk_wmem_queued even when copy is ~64K with TSO, so skb->truesize ends
up far below skb->len.

TCP relies on the opposite. tso_fragment() and tcp_fragment() do
skb->truesize -= nlen, and tcp_trim_head() subtracts the trimmed
length on a partial ACK. A plain TSO split or partial ACK therefore
wraps skb->truesize to ~4G and drives sk_wmem_queued negative. The
next __tcp_transmit_skb() then does refcount_add(skb->truesize,
&sk->sk_wmem_alloc), saturating the refcount (WARN, panic with
panic_on_warn). TSQ stalls for good and tcp_wfree() can never bring
sk_wmem_alloc back to zero, so the subflow sock is leaked.

An MPTCP socket, SO_ZEROCOPY and a MSG_ZEROCOPY send from a THP backed
buffer over an SG capable device such as loopback or veth is enough.

zerocopy_fill_skb_from_iter() charges PAGE_SIZE per page. Would
something like PAGE_ALIGN(offset_in_page(offset) + copy) work here, or
would you rather split the dfrags per page? Either way this needs to
be fixed before the path is made reachable.

[Severity: Medium]
With SO_ZEROCOPY now settable, the MSG_ZEROCOPY path in mptcp_sendmsg()
becomes reachable. The ubuf reuse it relies on does not seem to work
for back-to-back sends.

At the end of every mptcp_sendmsg(), __mptcp_push_pending() ends up in
__subflow_push_pending(), which normally hands every dfrag to the
subflow and sets msk->first_pending = mptcp_send_next(sk), i.e. NULL.
The dfrag is still the tail of msk->rtx_queue, and its skb can still
sit unsent at tcp_write_queue_tail(ssk) because of MSG_MORE, TCP_CORK,
Nagle, TSO deferral, cwnd or TSQ.

On the next MSG_ZEROCOPY call mptcp_pending_tail() returns NULL since
msk->first_pending is NULL. So msg_zerocopy_realloc() gets no uarg to
extend and allocates a new one each time. mptcp_sendmsg_frag() then
finds skb_zcopy(skb) != dfrag->ubuf on the subflow tail skb, calls
tcp_mark_push() and goes to alloc_skb.

In the common streaming case every syscall therefore gets its own
notification, a forced push and a fresh skb. The ubuf sharing and
tail coalescing that the MSG_ZEROCOPY sendmsg patch earlier in the
series was designed for never kicks in. Nothing breaks, but it costs
CPU and produces smaller packets.

Was the intent to reuse the ubuf of the last dfrag in msk->rtx_queue
while its skb is still at the subflow write queue tail, rather than
only looking at the pending one? It would be nice to have that sorted
out before the sockopt is exposed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796808587.git.tanggeliang%40kylinos.cn
