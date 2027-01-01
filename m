Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797373;
	b=iIYDXnXriKl/nYa/KdXf8EV8T8/DV+0T1lH0nsw7yaGLDzzQpFkmzI6twziorRM2HZrd
	 RchpsQ/VzlIo6isNj0dN1ARmM+UwqQrdbIMItm6nBiDR1y9U3m5yghRvTvAqq0QCwY4g9
	 wreVluQtFsGjk2iSbDNJIflZ96Bt352G5DN+kHE1UXgU8mrSkfTQpxImS88vd8b4nlagK
	 9xt/ubb8yweGQ31cOY446oP+eYelbrUOewb/Ls9gZ5HIjIqi2CJulglq7+JmubTT4KzKT
	 T+X6UjIxAHz0BbxDUOEwQ1IirNxemJkQ0+ZMr85h54Y4MiBqPcHHN7VoHcXPsDGJVvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797373;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ePmSjjP/nVtugm2Z2O71GRe56QsoTeQCLIDZ1Ru7m9k=;
	b=hiYky291Dzo2GRZ1qp3Gbk4hhgBsBtJw8ZmufsutcnxHwtQ9V8J8Hs0AmuaaSAq2B3C4
	 pnPgN5CurJMJWN0kviI0Wlc6xjUjhXF/ZIXgmPSbUjztIfeNqlO0mfOcWuwDuVBi5xRL4
	 RltmBwsRfJYX6jtfnZMlph2d/2ly58+/SyAa/zmbmwC7/hCjcBhSxgwnEDr6qDUtZLfqF
	 O23SUqw34Ef5nZkKS9ufew8jgYteqIsWUZcPTljlxVkmdGgQvjSB7wUTtcvoPZcKwCn8l
	 4zDf9HqVbGZl2iXP8GdozW2hVBsNkIOxij9+xuwtP/p4UQzvcelFGjP03b4psWhMkfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEELz+bb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42E0606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEELz+bb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BD5C1F000C4;
	Fri,  1 Jan 2027 09:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797372;
	bh=ePmSjjP/nVtugm2Z2O71GRe56QsoTeQCLIDZ1Ru7m9k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JEELz+bb2rKFIHtqHLCsKeB9LWhop+nrLPUgdRsJXuHDaZ43k6t6dYsEh32kSuU+/
	 IKLm/UjMpDPUXyLRyzOXO0UPUIelJdcu1Fy+K3bE9df2dRY8ShQQFmdT0MG1aO8rej
	 rNyCwmTmIM9Ulp2Og/65OVSgWuVGCyWoVcZbaM2uz8LlQVLhZOSwpAyeuWaIW4PaIL
	 U7Z5vr2v25+iQqyw/F1THa8wf9v2fqWgj2zR0Jzk+uWYkC69SMZJ5+5On7NawOOAqp
	 0n1kWn6/8apG0A4W792yfk9mvRkKqTjAAwUBixgw72185n7N888trRpDNfhUSxchaQ
	 edOcltrf++32Q==
Subject: Re: [PATCH mptcp-next v9 13/13] mptcp: pm: kernel: skip not fully
 established msk
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:11 +0000
Message-ID: <179879737180.3131.14106084575349870781@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-13-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-13-1d4dd1835388@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says that after a fallback the connection
  is no longer closed when removing the ID 0 endpoint, when removing the…
- [Low] The patch is presented as skipping needless work, but it also
  fixes a user-visible failure and carries no Fixes: tag.
- [Low] The new comment in mptcp_pm_nl_lock_sock() justifies skipping
  connections that are not fully established because 'The endpoints will…
- [Low] The comment above mptcp_pm_nl_lock_sock() still says only 'Only
  if not disconnected in the meantime: not for the next connection'.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  pm.work_pending is computed in mptcp_pm_kernel_init() before the msk…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_lock_sock() decides that a connection is ready from…

--

mptcp: pm: kernel: skip not fully established msk

This commit makes the in-kernel path manager skip connections that are not
fully established, or that fell back to TCP, when endpoints are removed or
have their flags changed. The checks are moved into mptcp_pm_nl_lock_sock(),
with a lockless early exit when the endpoints are already due to be looked at
once the connection is fully established.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index e6fbf1e0d93b6..652e4cc00fb59 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1020,11 +1020,20 @@ static bool mptcp_pm_nl_lock_sock(struct mptcp_sock *msk)
>  	struct sock *sk = (struct sock *)msk;
>  	u32 token = READ_ONCE(msk->token);
>  

[Severity: Low]
This isn't a bug, but should the comment above mptcp_pm_nl_lock_sock() in
net/mptcp/pm_kernel.c be updated as well? It still only describes the
disconnect check:

/* Only if not disconnected in the meantime: not for the next connection */

With this patch, the helper also returns false for connections that fell back
to TCP or are not fully established. It can also set msk->pm.work_pending
while returning false, through mptcp_pm_nl_too_early():

	too_early = !READ_ONCE(msk->fully_established);
	if (too_early)
		WRITE_ONCE(msk->pm.work_pending, true);

Could the comment mention these conditions and the work_pending side effect?

> -	if (!mptcp_pm_is_kernel(msk))
> +	if (!mptcp_pm_is_kernel(msk) || __mptcp_check_fallback(msk))
> +		return false;

[Severity: Low]
Is the __mptcp_check_fallback() test added to mptcp_pm_nl_lock_sock() in
net/mptcp/pm_kernel.c also a fix for a user-visible issue, and if so, should
it carry a Fixes: tag?

Before this patch, toggling the fullmesh flag of a subflow endpoint could shut
down the only subflow of a connection that had fallen back to TCP, if its
initial subflow used that endpoint:

mptcp_pm_nl_set_flags_all()
  mptcp_pm_nl_fullmesh()
    mptcp_pm_rm_subflow()
      mptcp_pm_rm_addr_or_subflow()
        mptcp_subflow_shutdown()
          tcp_shutdown(ssk, how);
    mptcp_pm_create_subflow_or_signal_addr()
      returns early, fully_established was cleared by the fallback

The commit message mentions that "the connection is no longer closed either"
when "changing its fullmesh flag", but does not describe the previous
behaviour as a bug.

Could the fallback check be split out with a Fixes: tag, or could the commit
message say that this is deliberately not targeted at stable?

> +
> +	/* The endpoints will already be looked at once fully established: the
> +	 * barrier pairs with the implied one in schedule_work()
> +	 */

[Severity: Low]
Is this comment in mptcp_pm_nl_lock_sock() (net/mptcp/pm_kernel.c) accurate
for mptcp_nl_remove_id_zero_address()?

For ID 0, mptcp_pm_nl_del_addr_doit() returns before changing any pernet
endpoint state:

	if (addr.addr.id == 0)
		return mptcp_nl_remove_id_zero_address(sock_net(skb->sk), &addr.addr);

If a matching connection is not fully established yet, the helper returns
false and the removal is skipped for that connection. The worker later only
looks at endpoints in the pernet list, so nothing sends the RM_ADDR for ID 0
or closes the initial subflow. The netlink command still returns 0.

The commit message says this is intended ("no longer closed, nor later"), but
the comment reads as if the work is deferred for all callers.

Could the comment mention the ID 0 exception, or should this caller be handled
separately?

> +	smp_mb();
> +	if (!READ_ONCE(msk->fully_established) &&
> +	    READ_ONCE(msk->pm.work_pending))
>  		return false;
>  
>  	lock_sock(sk);
> -	if (token && token == msk->token && mptcp_pm_is_kernel(msk))
> +	if (token && token == msk->token && mptcp_pm_is_kernel(msk) &&
> +	    !mptcp_pm_nl_too_early(msk))
>  		return true;

[Severity: Medium]
Can a fallback still complete after mptcp_pm_nl_lock_sock() in
net/mptcp/pm_kernel.c has returned true, and lead to the connection being
closed?

The commit message says:

    After a fallback, the connection is no longer closed either when
    removing the ID 0 endpoint, or the one used by the initial subflow, or
    when changing its fullmesh flag, as with plain TCP connections.

__mptcp_try_fallback() in net/mptcp/protocol.c only takes msk->fallback_lock,
and may run without the msk socket lock. The netlink thread does not hold the
ssk lock until mptcp_subflow_shutdown(), so this sequence looks possible:

netlink thread
  mptcp_pm_nl_lock_sock() returns true

softirq, on the subflow
  subflow_check_data_avail()
    mptcp_try_fallback()
      WRITE_ONCE(msk->fully_established, false);
      set_bit(MPTCP_FALLBACK_DONE, &msk->flags);

netlink thread
  mptcp_pm_rm_subflow()
    mptcp_pm_rm_addr_or_subflow()
      mptcp_subflow_shutdown()
        if (__mptcp_check_fallback(mptcp_sk(sk)))
          tcp_shutdown(ssk, how);

In the mptcp_pm_nl_fullmesh() case, mptcp_pm_create_subflow_or_signal_addr()
would then return early because fully_established was cleared, so the closed
subflow is not replaced.

The window is narrow, and smaller than before this patch. Should the fallback
state be checked again before shutting down the subflow, or could the commit
message mention the remaining window?

[Severity: Medium]
This is a pre-existing issue, but can an added endpoint be missed when
msk->fully_established is set while sk_state is not TCP_ESTABLISHED yet?

mptcp_pm_nl_too_early() in net/mptcp/pm_kernel.c only looks at
msk->fully_established, while mptcp_pm_create_subflow_or_signal_addr() uses
the stricter mptcp_is_fully_established(), which also checks sk_state.

The two can disagree while the netlink thread owns the msk socket lock, as
mptcp_propagate_state() in net/mptcp/subflow.c then defers the state change:

	msk->pending_state = ssk->sk_state;
	__set_bit(MPTCP_SYNC_STATE, &msk->cb_flags);

Starting with an msk in TCP_SYN_SENT and work_pending set to false, if both
the SYN+ACK and the first DATA_ACK or ADD_ADDR are processed between
lock_sock() and the pm.lock section in mptcp_pm_nl_too_early():

  - mptcp_pm_fully_established() sees work_pending == false, schedules
    nothing, and sets MPTCP_PM_ALREADY_ESTABLISHED

  - mptcp_pm_nl_too_early() returns false without setting work_pending

  - mptcp_pm_create_subflow_or_signal_addr() returns early because of
    sk_state

Would the new endpoint then stay unused by this connection until another
endpoint operation visits it?

The parent commit did the same check under the same socket lock, so this patch
only moves it.

>  
>  	release_sock(sk);
> @@ -1041,22 +1050,18 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
>  		struct sock *sk = (struct sock *)msk;
>  		struct mptcp_addr_info mpc_addr;
>  
> -		if (__mptcp_check_fallback(msk) || !mptcp_pm_nl_lock_sock(msk))
> +		if (!mptcp_pm_nl_lock_sock(msk))
>  			goto next;

[Severity: Medium]
This isn't a bug introduced by this patch, but can
mptcp_nl_add_subflow_or_signal_addr() in net/mptcp/pm_kernel.c miss sockets
that are created but not connected yet?

For active sockets, work_pending is computed at socket() or disconnect() time,
in mptcp_pm_kernel_init():

	WRITE_ONCE(pm->work_pending,
		   (!!mptcp_pm_get_endp_subflow_max(msk) &&
		    subflows_allowed) ||
		   !!mptcp_pm_get_endp_signal_max(msk));

The msk is only visible to mptcp_token_iter_next() later on, once
mptcp_connect() has called mptcp_token_new_connect(). With this sequence:

  socket()         no usable endpoint, work_pending = false
  endpoint added   msk not hashed yet, not visited by the iterator
  connect()        msk hashed, work_pending not evaluated again

mptcp_pm_fully_established() in net/mptcp/pm.c then sees work_pending == false
and does not schedule the worker. Does this mean the new endpoint is not used
by this connection?

Passive sockets seem to have the same window, but much shorter, in
mptcp_sk_clone_init() between __mptcp_init_sock() and mptcp_token_accept().

Would it make sense to evaluate work_pending again once the msk has been
hashed?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
