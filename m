Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765430;
	b=Hr+TkMizZmqvS5LJSTepeyZT5xJrPQaNo5te2kO59ciGax9B/qpJ0XWB2oNkalt/kuho
	 zpHHtGXvT9670mTkH93QlSK62ajXBGzoqVrVvr5aKWdJRqfuB+x75XOjwVW4/AUrLe26I
	 /WJZPwxVjN4BQGNfztSEh5gRIYCiRvGsHm/LT2wo3+EflMMGSd5X84JpbFnqH0Ry0s6QX
	 0ddqJuesdgDzSORUw78KB5HrnIqT5ZCDOL2u3IoRWESfP89qKtWau5ll9VuSYM9hBkX0G
	 YSStZ/pBmcrlYjNObNF5+zld/8eMMfuvhFFEq3j/HX3Pa+I9jQXq4MIjZno7qNoHA8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765430;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yirtttjiGaakOW+eCKHWAhA19s+SYXT4SRL1cvqIYoE=;
	b=Z+rkMou/x6/83Q9ioXnnPXX+28yr/9XjPAb0215yIqoSTTxck+SqATJNpc3lXXytMXeT
	 wRsK9rZakehk6hytE27kI3sI0H5Lt0cwDSZLKQju7NAO2NvOBbK0+zAVibABnBZ6fH2xY
	 hPGQVtdB5pNyWMpkStGCE9mTsZVhBM3vI9pQamA9cNeSW5m0KpuWjp7GXfhYR7pBpuRzx
	 1hDYGUaESCtmH8MKwfD0WCkNZN6HaAUPcd4A8kMLzBfW111B3AHsx7FALBSooojrN1fyl
	 3KzPSPDwC5D0Bp9uy91LFSpBjSWIP/eJwip6x+pQIXBTHK1vlLgpZdxZ11mWgpxY53A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTNXeYGK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803F0606A32D
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 21:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTNXeYGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED47D1F00936;
	Tue,  8 Dec 2026 21:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765430;
	bh=yirtttjiGaakOW+eCKHWAhA19s+SYXT4SRL1cvqIYoE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JTNXeYGKEKcMXPPvvYT/rESRPJDH96nFTdD9KG53iJzV/cHfIiI3BbsfBc2ULfT7O
	 ddUxjeIdvnFgHRGeZuOwGzhTH2DohpFXZkEH3pgPFu87M2WYNzBE4paT5/5nphuWzb
	 3YyHK1PbMHd89JAS0+lfqICqf+WlK7svDK3aW9ZtTUYqxiNP6P8STp0ae6kaTOjcYO
	 RSLItvErrfQKxVrEETKQMtCfVu3li5MlpDU8Ph+7mYkmal1LXsC2nKPOeslnM1pHZb
	 R2a0I1IIR7y5AJVfF6tyB579HOO8W7mKgnjYUuqQZJ6jwzy3BEcXCXEuo7ifW1kO0m
	 a2aJB1iF+GRrA==
Subject:
 Re: [PATCH mptcp-next v31 1/6] mptcp: count the DATA_FIN in mptcp_inq_hint
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 08 Dec 2026 21:30:29 +0000
Message-ID: <179676542947.3145.11880939115893993262@kernel.org>
In-Reply-To: <95e997da6e0a914ce9c0d008bd1939fd8e66009d.1796629227.git.geliang@kernel.org>
References: <95e997da6e0a914ce9c0d008bd1939fd8e66009d.1796629227.git.geliang@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch adds a new "readable EOF" state: a DATA_FIN that is
  pending but not yet processed (mptcp_pending_eof() is true,…
- [Low] In mptcp_inq_hint() (net/mptcp/protocol.c), the new comment "Like
  TCP, keep the hint non-zero when only EOF is left." copies the wording…

--

mptcp: count the DATA_FIN in mptcp_inq_hint

This patch makes mptcp_inq_hint() count the DATA_FIN byte (+1) when
SOCK_DONE is set or when the new mptcp_pending_eof() helper reports a
pending EOF. It also makes mptcp_recvmsg() and mptcp_splice_read() treat
a pending EOF as an exit condition, so they don't wait for mptcp_worker().

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 14fca55d46199..fd714a5a56778 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -2480,22 +2491,16 @@ static bool mptcp_move_skbs(struct sock *sk)
>  static unsigned int mptcp_inq_hint(const struct sock *sk)
>  {
>  	const struct mptcp_sock *msk = mptcp_sk(sk);
> -	const struct sk_buff *skb;
> +	u64 hint_val = mptcp_data_avail(msk);
>  
> -	skb = skb_peek(&sk->sk_receive_queue);
> -	if (skb) {
> -		u64 hint_val = mptcp_data_avail(msk);
> -
> -		if (hint_val >= INT_MAX)
> -			return INT_MAX;
> -
> -		return (unsigned int)hint_val;
> -	}
> +	if (hint_val >= INT_MAX)
> +		return INT_MAX;
>  
> -	if (sock_flag(sk, SOCK_DONE))
> -		return 1;
> +	/* Like TCP, keep the hint non-zero when only EOF is left. */
> +	if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
> +		hint_val += 1;

[Severity: Low]
This isn't a bug, but the comment only covers the empty-queue case.

The code adds the FIN byte whenever SOCK_DONE is set or an EOF is pending,
including while data is still queued, so the hint becomes data_avail + 1.
That is the case the "expected=51 actual=50" reproducer in the commit
message is about.

Could the comment say that the FIN byte is counted on top of any queued
data, as TCP does?

>  
> -	return 0;
> +	return (unsigned int)hint_val;
>  }
>  
>  static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
> @@ -2544,6 +2549,10 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
>  		if (!list_empty(&msk->backlog_list) && mptcp_move_skbs(sk))
>  			continue;
>  
> +		/* A pending EOF acts like a FIN at the queue tail. */
> +		if (mptcp_pending_eof(sk, NULL))
> +			break;
> +

[Severity: Low]
Should mptcp_poll() also report this pending-EOF state as readable?

With this change, mptcp_recvmsg() and mptcp_splice_read() return EOF and
mptcp_inq_hint() reports 1 while a DATA_FIN is pending but not yet
processed. At that point RCV_SHUTDOWN and SOCK_DONE are still clear.

This window comes from move_skbs_to_msk(), which leaves the DATA_FIN to
the worker:

net/mptcp/protocol.c:move_skbs_to_msk() {
    ...
	if (mptcp_pending_data_fin(sk, NULL))
		mptcp_schedule_work(sk);
	return moved;
}

The reader can drain the receive queue before mptcp_worker() runs
mptcp_check_data_fin(). In that case mptcp_poll() only checks:

	if (shutdown & RCV_SHUTDOWN)
		mask |= EPOLLIN | EPOLLRDNORM | EPOLLRDHUP;

	if (state != TCP_SYN_SENT && state != TCP_SYN_RECV) {
		mask |= mptcp_check_readable(sk);

Here mptcp_check_readable()->mptcp_epollin_ready() returns false because
mptcp_data_avail() is 0.

So poll() says the socket is not readable. Meanwhile recv() or splice()
would return 0 without blocking, and the last TCP_CM_INQ cmsg said 1.

With TCP, tcp_fin() sets RCV_SHUTDOWN when it processes the FIN, so
tcp_poll() and tcp_recvmsg() agree.

A level-triggered application that polls before each read would wait
until the worker sets RCV_SHUTDOWN and wakes it via mptcp_close_wake_up().

Before this patch, recvmsg() returned -EAGAIN, poll() reported not
readable and the hint was 0, so all three agreed. The later patches in
the series don't seem to change mptcp_poll() or mptcp_epollin_ready().

>  		/* only the MPTCP socket status is relevant here. The exit
>  		 * conditions mirror closely tcp_recvmsg()
>  		 */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796629227.git.geliang%40kernel.org
