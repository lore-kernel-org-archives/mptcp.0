Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860326;
	b=zESqobdDAsUhx6Z2H8pwUkH9Ug9tuTo2xwMdWW/FNPlYlXAzrbAiXAGpEFaGHZGHj5nU
	 V6k7SNJAsPmY4yQB0fWyuVzbiE7sSpBmrcJ3Th5c/XAZSVOwOu8YRx6v5oCejdjHR5/mp
	 REgF/AeNW1UpEdyn1mYUSgfAcngzP5+rPcBxzrXKHkAFXT7L/vUlK6Qob1kkD/KRNPRGl
	 xrQB9gF84eQs16SyWkpPuiN0EnNe9FExFihOZdoQ//RYLerMubYCtfZ324hRfc4n4SaRz
	 HMsICBvp09sLlltT0cOeggFpHZ/MC9sU591Fcqpwfw9fKAVEjH21C9FJ95KGz04hOYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860326;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S2YNbPwDqD9rpwQg7rjEcjTj3e5cFcY58/eln34psi0=;
	b=UufmgXYVLVf35nrXGSY+aQ21UIJJbs7mhNd3Ir+1lXgOXS+g/JbJZmbQRxfajclh2N2G
	 0/DB5EUNBEMoA26gKuyKuKXwcnIi38FmIyilqhGyVu8O2kgRNIGZEkHKgb8+AwiAsHXqT
	 tRqRl3H0Uo84B/O/xLVgnIX71BUH80uCT0e4sSor5or5Kw9ms/NcCUFFhMv9zrNXUcz2l
	 2jrpcJMXJWYeiBycPaSFc09YBxAr3gHQkbR9sIhiS6Ur1q2TcL5/aSqS96WMqpdz954+k
	 gqakIWlotO6XqMmeZzB4nID7Um2VSdjK29Srd66+RrOKq55iF82n8rFC1F7XwNU5fKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaGEilzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE633606A6A0
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 13:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaGEilzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DECE1F000D9;
	Mon, 21 Dec 2026 13:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860326;
	bh=S2YNbPwDqD9rpwQg7rjEcjTj3e5cFcY58/eln34psi0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NaGEilzhIq194suR8JPPEGu0Wy6OqhavgdM9dQyomPpeRbXYnFP7npMD084f28Pa5
	 Fez+Gn9nG4AkxlMFNvXjhMWYbPFas46CiOZog68Xke+WYvb/YBnPkOYb3dodsD5rEO
	 3/4MmreDO4/6/NZznUq73jUq996c61S8q/epWYGdOMuFz6j/cRjcWl4akKN5PNKImA
	 uzDX6B7LsQl7Xu0aLJFc6mL1JddLAO41gTQsO4gAcii9WhfB//FCn77WAmqODtmdsQ
	 sOIfa+9jjgPctAnkKjPEOMIZymWBYuo4zUZQ1olR2+j2SdDqPE3pAXwO5TrxhEhRd9
	 y4vMI1IxvRc+Q==
Subject: Re: [PATCH v17 4/6] mptcp: handle SO_ZEROCOPY in setsockopt
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Mon, 21 Dec 2026 13:38:46 +0000
Message-ID: <179786032604.3145.5806315143654234188@kernel.org>
In-Reply-To: <c366cf0275901f8b07239184df05139f0f3c0400.1797725557.git.geliang@kernel.org>
References: <c366cf0275901f8b07239184df05139f0f3c0400.1797725557.git.geliang@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mptcp_poll() never sets EPOLLERR when the msk sk_error_queue has
  entries, so poll()/epoll() never report MSG_ZEROCOPY completions.
- [Medium] The MSG_ZEROCOPY path in mptcp_sendmsg(), which this patch
  makes reachable by allowing SO_ZEROCOPY, releases the caller's…
- [Low] The commit message says the patch annotates the lockless
  setsockopt_seq race, but the annotation covers only one writer.
- [Low] The comment in mptcp_recvmsg() (net/mptcp/protocol.c:2739) still
  says "MSG_ERRQUEUE is really a no-op till we support IP_RECVERR".

--

mptcp: handle SO_ZEROCOPY in setsockopt

This patch lets MPTCP setsockopt() accept SO_ZEROCOPY. A new helper,
mptcp_setsockopt_sol_socket_zerocopy(), sets SOCK_ZEROCOPY on the msk and
on all subflows. It also syncs the flag in sync_socket_options() and adds
READ_ONCE()/WRITE_ONCE() annotations to setsockopt_seq.

> SO_ZEROCOPY is currently rejected by MPTCP setsockopt with -EOPNOTSUPP,
> even though the matching MSG_ZEROCOPY path in mptcp_sendmsg() is wired
> up. As a result MSG_ZEROCOPY silently falls back to a copy on MPTCP
> sockets because the opt-in flag is never set.

[Severity: Medium]
Does the MSG_ZEROCOPY path in mptcp_sendmsg() build? The out label releases
the ubuf with a helper that doesn't appear to exist anywhere in the tree:

net/mptcp/protocol.c:mptcp_sendmsg() {
    ...
out:
	if (ubuf)
		net_zcopy_complete(NULL, ubuf, zc);
	release_sock(sk);
	return copied;
}

include/linux/skbuff.h only provides net_zcopy_get(), net_zcopy_put() and
net_zcopy_put_abort().

With CONFIG_MPTCP=y, wouldn't net/mptcp/protocol.c fail to compile from
"mptcp: add MSG_ZEROCOPY support" onward? That would also break bisection.
Nothing later in the series seems to add or replace this helper.

Whatever replaces it has two jobs:

  - drop the reference taken by msg_zerocopy_realloc(), which includes a
    sock_hold() on the msk for a new ubuf
  - report copy fallbacks, i.e. zc == false after the -EFAULT fallback or
    the TFO copied_syn case

TCP handles the second part in tcp_sendmsg_locked() by clearing
uarg_to_msgzc(uarg)->zerocopy before net_zcopy_put().

Without both parts, wouldn't every MSG_ZEROCOPY send either leak the ubuf
reference or report a copy as zerocopy?

> diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
> index fcf6feb2a9eb5..921a781c2bd2f 100644
> --- a/net/mptcp/sockopt.c
> +++ b/net/mptcp/sockopt.c
> @@ -175,6 +175,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct mptcp_sock *msk, int optnam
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

[Severity: High]
Now that SOCK_ZEROCOPY can be set on the msk, mptcp_sendmsg() keeps
MSG_ZEROCOPY and calls msg_zerocopy_realloc() on the msk.

On completion, __msg_zerocopy_callback() queues an SO_EE_ORIGIN_ZEROCOPY
skb on msk->sk_error_queue with ee_errno == 0 and calls
sk_error_report(). sk_err is never set.

Can poll() report these completions? mptcp_poll() only checks sk_err:

net/mptcp/protocol.c:mptcp_poll() {
    ...
	if (READ_ONCE(sk->sk_err))
		mask |= EPOLLERR;
    ...
}

tcp_poll() also checks the error queue:

net/ipv4/tcp.c:tcp_poll() {
    ...
	if (READ_ONCE(sk->sk_err) ||
	    !skb_queue_empty_lockless(&sk->sk_error_queue))
		mask |= EPOLLERR;
    ...
}

The documented way for MSG_ZEROCOPY users to learn about completions is to
wait for POLLERR. On MPTCP, wouldn't poll(-1) block forever, and poll()
with a timeout always expire?

TCP applications moved to MPTCP transparently used to get -EOPNOTSUPP
here. Now the setsockopt succeeds and the later poll() hangs.

The msg_zerocopy selftest in this series doesn't catch this.
do_recv_remaining_completions() prints "missing notifications" to stderr
but doesn't fail the test.

Should mptcp_poll() also test sk_error_queue, as tcp_poll() does?

> +	sockopt_seq_inc(msk);
> +
> +	mptcp_for_each_subflow(msk, subflow) {
> +		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
> +		bool slow = lock_sock_fast(ssk);
> +
> +		sock_valbool_flag(ssk, SOCK_ZEROCOPY, val);
> +		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);

[Severity: Low]
The commit message says this write is annotated with WRITE_ONCE() to pair
with the new READ_ONCE() in subflow_syn_recv_sock(). Is this the only
writer that got annotated?

For a listening msk, the listener ssk is on msk->conn_list. The other
subflow loops in sockopt.c therefore also write listener->setsockopt_seq.
They still use a plain store while holding only the ssk lock:

    subflow->setsockopt_seq = msk->setsockopt_seq;

These stores are in:

  - mptcp_sol_socket_sync_intval()
  - mptcp_setsockopt_sol_socket_linger()
  - mptcp_setsockopt_sol_tcp_congestion()
  - mptcp_sockopt_sync_locked()

The ssk lock doesn't exclude the softirq reader in subflow_syn_recv_sock().

The msk-level field has the same pattern. sockopt_seq_inc(), which this
helper calls, uses a plain store:

	msk->setsockopt_seq = sockopt_seq_reset((struct sock *)msk) + seq;

mptcp_sk_clone_init() then reads the listener's value from softirq without
the msk lock:

	msk->setsockopt_seq = mptcp_sk(sk)->setsockopt_seq;

Should these be annotated as well, so the race described in the commit
message is fully covered?

[ ... ]

> @@ -387,7 +415,6 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
>  	 * SO_CNX_ADVICE is currently unsupported, could possibly be relevant,
>  	 * but likely needs careful design
>  	 *
> -	 * SO_ZEROCOPY is currently unsupported, TODO in sndmsg
>  	 * SO_TXTIME is currently unsupported
>  	 */

[Severity: Low]
This isn't a bug, but mptcp_recvmsg() has a similar comment that is now
stale:

	/* MSG_ERRQUEUE is really a no-op till we support IP_RECVERR */
	if (unlikely(flags & MSG_ERRQUEUE))
		return inet_recv_error(sk, msg, len);

With SO_ZEROCOPY enabled, recvmsg(MSG_ERRQUEUE) now returns
SO_EE_ORIGIN_ZEROCOPY notifications from msk->sk_error_queue whether or not
IP_RECVERR is set. Should this comment be updated as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797725557.git.geliang%40kernel.org
