Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797368;
	b=BILyzuKInlRzDd79B+haShyU9gVy3D7Ge3LsVYhhAWicrXaU0yQTyS0HROfhYeInZVIt
	 Bxwt68UJKWy3FT5sxjdPgi5SPTkuzN6Mi2+2Tx8Oph/1Yo2Jm1ilvLIvDlh2uXdfEr06w
	 EQ2qdVXFR291sWRmByReOLHagbcUOG/7krnEgQCV7HO5lY5MPGTqHyhC40NPjH/OJdlPL
	 XRd6QmK34+vIJPCeUVynfelmv488BmDUPRaA5SponroukY0d9/DGqDUVwcauuAGRly9hx
	 trIkr7r6s4/M1lXFL5UiR2c4nMmZ5k7cM2w1OKcs7e+nlpFdr34pthYbYhEzUZBzj/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797368;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+vP1ZGYIL7PUHyeyPOd9m2Ny7nhwW88grdeJXdoP9vM=;
	b=Y0z4oHMEeJ0mpLFurEQstR9kTYDBMfwvIXvmMjKVMwrRRKu7r6NNw59mOcprvuApTSkG
	 QZyDja9VVt540icfd14f186GF97NszvN69g7ZjIQHXcL9P6wLU7JDzRqkj8GdTwGnEWOI
	 irdsrsnyfsnHn4mLIvBAK2gWS3+CV2L4yyGeR94DCd3/8EC17F3+JyZ33tNzKNwZ/asjI
	 krMb9Ti4SrsXkLs+nGzXhYhrX+zGe/hS/lhcroDPTSQlo1tCAR5KzFHvx+o4SFFCKycxY
	 DOwyjhWfuE4uZ9VMuTeB1L34whpL3jjzYtvfvlQQrtifbRwEWJrfYEU7rJqzx1oidRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHx7fZo9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679EA606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHx7fZo9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0937B1F000D3;
	Fri,  1 Jan 2027 09:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797368;
	bh=+vP1ZGYIL7PUHyeyPOd9m2Ny7nhwW88grdeJXdoP9vM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EHx7fZo90bQKJLhGSVZMmf9RmPn5TGyJGWz5whM1L1hREvsiVzLwGN7aWyBexGQW3
	 nBX5xkiS6V9CRmhsxmpsWFm3Ie6KUFQYqcDonEoIzGMwwF5bn0VmW9jCHz1qwkgb08
	 z97pQbbnVPIUlwZxdalP5mPSvsjqMs0GjdQAcYi4lP7AnhXMsFn/KLfkWj44QZnNIC
	 EtE8BEZ9YzlIH3qnoqDIexmgggRSiOdrHZfxMkMIZnteqmiRK5xsW40PDLzqVSRLZY
	 5JpjLGDQm/Eb+mw3Llirx81RsQZlVbZ8xVl3O54C994lPsviJnh4HJ5ZtkkTiXPPK2
	 13Qf9dTWPZ4Pw==
Subject: Re: [PATCH mptcp-next v9 06/13] mptcp: pm: kernel: use endp added
 before fully estab
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:07 +0000
Message-ID: <179879736763.3131.2166873897634204894@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-6-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-6-1d4dd1835388@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 (2) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not cover an endpoint added after socket() (or
  after a disconnect, or after a failed connect()) but before the next…
- [Medium] At this commit, mptcp_nl_add_subflow_or_signal_addr() checks
  the PM type before lock_sock() and does not check it again afterwards.
- [Medium] mptcp_pm_nl_too_early() only tests msk->fully_established,
  while mptcp_pm_create_subflow_or_signal_addr() needs…
- [Medium] On the passive side, mptcp_sk_clone_init() computes
  pm.work_pending through __mptcp_init_sock() before…
- [Low] The patch adds a __mptcp_check_fallback(msk) test in
  mptcp_nl_add_subflow_or_signal_addr(), so adding an endpoint now skips…
- [Low] mptcp: pm: mptcp_pm_nl_too_early() leaves work_pending stuck true

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_create_subflow_or_signal_addr() can use a SIGNAL|SUBFLOW…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_token_iter_next() can skip a socket when an earlier one is…

--

mptcp: pm: kernel: use endp added before fully estab

When an endpoint is added, connections that are not fully established yet
were skipped, and never used the new endpoint if there were none available
when they were created. This patch marks the path-manager work as pending for
such connections, so the endpoints are looked at once the connection is fully
established.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 76f07a510dc7f..427c5867df629 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1000,6 +1000,20 @@ static bool mptcp_pm_kernel_get_priority(struct mptcp_sock *msk,
>  	return backup;
>  }
>  
> +/* The endpoints will only be looked at once fully established */
> +static bool mptcp_pm_nl_too_early(struct mptcp_sock *msk)
> +{
> +	bool too_early;
> +
> +	spin_lock_bh(&msk->pm.lock);
> +	too_early = !READ_ONCE(msk->fully_established);

[Severity: Medium]
Is testing only msk->fully_established enough in mptcp_pm_nl_too_early()?
mptcp_pm_create_subflow_or_signal_addr() in net/mptcp/pm_kernel.c has a
stricter check, which also requires sk_state to be TCP_ESTABLISHED:

	if (!mptcp_is_fully_established(sk))
		return;

While the netlink task owns the msk, mptcp_propagate_state() in
net/mptcp/subflow.c defers the state change to release_sock():

	} else {
		msk->pending_state = ssk->sk_state;
		__set_bit(MPTCP_SYNC_STATE, &msk->cb_flags);
	}

but check_fully_established() sets msk->fully_established immediately.

For a client msk in TCP_SYN_SENT with work_pending == false, can this
sequence happen?

netlink task
  lock_sock(sk)

softirq
  SYN-ACK: the switch to TCP_ESTABLISHED is deferred
  first DATA_ACK or ADD_ADDR: fully_established = true
  mptcp_pm_fully_established()
    work_pending is false, so nothing is scheduled
    MPTCP_PM_ALREADY_ESTABLISHED is set

netlink task
  mptcp_pm_nl_too_early() returns false, work_pending stays false
  mptcp_pm_create_subflow_or_signal_addr() returns early
  release_sock(sk) syncs the state, without notifying the PM

If so, the new endpoint would still not be used by this connection. The
window is narrow, and this interleaving was already missed before this patch,
but the same test is still used at the end of the series.

> +	if (too_early)
> +		WRITE_ONCE(msk->pm.work_pending, true);

[Severity: Low]
Can this leave msk->pm.work_pending stuck to true when the new endpoint
has neither the signal nor the subflow flag?

mptcp_pm_nl_add_addr_doit() calls mptcp_nl_add_subflow_or_signal_addr()
for any new endpoint, including laminar ones, or ones with only the
backup flag or no flags at all. mptcp_pm_nl_too_early() then sets
work_pending without looking at the endpoint counters, while
mptcp_pm_kernel_init() only sets it when there is something to use:

	WRITE_ONCE(pm->work_pending,
		   (!!mptcp_pm_get_endp_subflow_max(msk) &&
		    subflows_allowed) ||
		   !!mptcp_pm_get_endp_signal_max(msk));

If there are no other endpoints, once the connection is fully
established, mptcp_pm_create_subflow_or_signal_addr() has nothing to
announce and no subflow to create, so it does not clear the bit of this
endpoint in msk->pm.id_avail_bitmap.

mptcp_pm_nl_check_work_pending() then finds this bit set in both
pernet->id_bitmap and msk->pm.id_avail_bitmap. As long as extra_subflows
is below the limit, it returns true and does not reset work_pending.

The lockless work_pending checks in mptcp_pm_subflow_established(),
mptcp_pm_subflow_check_next() and mptcp_pm_add_addr_echoed() are then no
longer effective for this connection, and the worker can be scheduled
for nothing on these events. The impact is limited to some extra work on
the control path, but before this patch, work_pending stayed false in
this case.

This is also still the case at the end of the series.

Could work_pending be set here only when the condition from
mptcp_pm_kernel_init() is met, maybe with a helper shared by the two? Or
would it be better for mptcp_pm_nl_check_work_pending() to ignore the
endpoints that can be used neither for a signal nor for a subflow?

[Severity: Medium]
This is a pre-existing issue, but can the later pass in
mptcp_pm_create_subflow_or_signal_addr() (net/mptcp/pm_kernel.c) use an
endpoint for a subflow without ever announcing it?

Suppose endpoint A has the signal flag, and endpoint B, listed after A, has
both the signal and subflow flags. Subflow capacity is available, and joins
to the initial address are allowed.

select_signal_address() returns A, which is announced. The subflow loop then
calls select_local_address(), which only looks at the subflow flag and the
availability bit, and returns B. The loop then clears the bit for B:

	__clear_bit(local.addr.id, msk->pm.id_avail_bitmap);

Later calls to select_signal_address() skip B because of:

	if (!test_bit(entry->addr.id, msk->pm.id_avail_bitmap))
		continue;

The same result is seen when both endpoints are configured before the socket
is created, so this is not specific to the early additions handled here.

> +	spin_unlock_bh(&msk->pm.lock);
> +
> +	return too_early;
> +}
> +
>  static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
>  					       struct mptcp_addr_info *addr)
>  {
> @@ -1010,8 +1024,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
>  		struct sock *sk = (struct sock *)msk;
>  		struct mptcp_addr_info mpc_addr;
>  

[Severity: High]
What happens when the endpoint is added after socket(), but before connect()?

The loop in mptcp_nl_add_subflow_or_signal_addr() (net/mptcp/pm_kernel.c)
only visits sockets that are already in the token table:

	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {

With no endpoints configured, mptcp_pm_kernel_init() has already set
work_pending to false at socket creation:

	WRITE_ONCE(pm->work_pending,
		   (!!mptcp_pm_get_endp_subflow_max(msk) &&
		    subflows_allowed) ||
		   !!mptcp_pm_get_endp_signal_max(msk));

mptcp_connect() in net/mptcp/protocol.c then calls mptcp_token_new_connect()
without refreshing work_pending. On the first DATA_ACK or ADD_ADDR,
mptcp_pm_fully_established() in net/mptcp/pm.c does not schedule the worker:

	if (READ_ONCE(pm->work_pending) &&
	    !(pm->status & BIT(MPTCP_PM_ALREADY_ESTABLISHED)))
		mptcp_pm_schedule_work(msk, MPTCP_PM_ESTABLISHED);

Doesn't this leave the symptom from the commit message in place, with the new
endpoint never used by this connection? No race is needed, and the length of
the window is chosen by the application.

The same seems to apply when the endpoint is added between a disconnect and
the next connect(), or after a failed connect(), where the token is destroyed
but the PM data is not reset.

The notes below the --- line mention the socket() to connect() case, but they
will not be part of the applied commit message. This is also still the case
at the end of the series.

Could the endpoint counters be re-evaluated under pm.lock in
mptcp_pm_fully_established(), or after the token insertion? If not, could the
limitation be described in the commit message?

[Severity: Medium]
Is there a similar window on the passive side, in mptcp_sk_clone_init()
(net/mptcp/protocol.c)? There, work_pending is computed before the msk
becomes visible to this loop:

CPU0
mptcp_sk_clone_init()
  __mptcp_init_sock()
    mptcp_pm_data_init()
      mptcp_pm_kernel_init()
        no endpoints, so work_pending = false

CPU1
mptcp_nl_add_subflow_or_signal_addr()
  walks past the bucket, the msk is not there yet

CPU0
  mptcp_token_accept()
    adds the msk to the bucket
mptcp_pm_fully_established()
  work_pending is false, so nothing is scheduled

If the first endpoint is added between these two steps, would the accepted
connection never announce or use it?

No lock seems to cover both the snapshot and the token insertion. The race
predates this patch and is very short, but it gives the symptom described in
the commit message, and the notes only mention the active side. The order is
unchanged at the end of the series.

Re-evaluating the counters after the token insertion, or in
mptcp_pm_fully_established() under pm.lock, looks able to close it.

[Severity: Medium]
This isn't a bug introduced by this patch, but can mptcp_token_iter_next() in
net/mptcp/token.c make this loop skip a connection? It resumes from a numeric
position in the bucket:

	if (num <= *s_num)
		continue;

Suppose sockets A and B are in the same bucket, in that order. The iterator
returns A and saves *s_num = 1. A is then closed or disconnected, and
mptcp_token_destroy() unlinks it before the next call.

B is now at position 1, so it is skipped, even though it was in the token
table the whole time. If B has work_pending == false, no endpoint scan is
scheduled for it later on.

An already established connection can be skipped in the same way, and the
other in-kernel PM loops use the same iterator, so a fix would belong in
net/mptcp/token.c.

> -		if (!READ_ONCE(msk->fully_established) ||
> -		    mptcp_pm_is_userspace(msk))
> +		if (mptcp_pm_is_userspace(msk) || __mptcp_check_fallback(msk))
>  			goto next;

[Severity: Low]
This isn't a bug, but could the commit message mention the new
__mptcp_check_fallback() test in mptcp_nl_add_subflow_or_signal_addr()
(net/mptcp/pm_kernel.c)?

At this commit, __mptcp_try_fallback() does not clear msk->fully_established.
A connection that fell back to TCP after being fully established was
previously handled by this loop, and could reach
mptcp_pm_create_subflow_or_signal_addr()->__mptcp_subflow_connect(). It is
now skipped entirely.

The new behaviour looks desirable, but the commit message and its backport
note only discuss connections that are not fully established yet. The flag is
only cleared on fallback by a later patch in the series, "mptcp: no longer
fully_established after a fallback".

>  
>  		/* if the endp linked to the init sf is re-added with a != ID */
> @@ -1019,11 +1032,15 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
>  		mpc_addr.port = 0; /* entries for ID0 don't have a port */
>  
>  		lock_sock(sk);
> +		if (mptcp_pm_nl_too_early(msk))
> +			goto unlock;

[Severity: Medium]
Should the PM type be checked again in mptcp_nl_add_subflow_or_signal_addr()
(net/mptcp/pm_kernel.c) once the socket lock is held?

mptcp_pm_is_userspace(msk) is only checked before lock_sock(), which can
sleep. If the netns PM type was changed to userspace, could this happen?

netlink task
  mptcp_pm_is_userspace(msk) is false
  lock_sock(sk) waits

mptcp_disconnect()
  clears fully_established
  mptcp_pm_data_reset() re-reads the PM type: now userspace

netlink task
  mptcp_pm_nl_too_early() sets work_pending = true

This would not respect the rule documented in mptcp_pm_kernel_init():

	/* pm->work_pending must be only be set to 'true' when
	 * pm->pm_type is set to MPTCP_PM_TYPE_KERNEL
	 */

mptcp_pm_worker() in net/mptcp/pm.c calls __mptcp_pm_kernel_worker() without
checking the PM type, so in-kernel endpoints could then be used on a
connection managed by the userspace PM.

This is fixed later in the series by "mptcp: pm: kernel: no cmd after a
disconnect", which checks the token and the PM type again under the lock.

If this patch is backported alone, would it be worth noting in the commit
message that the follow-up is needed as well?

> +
>  		spin_lock_bh(&msk->pm.lock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
