Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234585;
	b=1gUgewMy9R+lXVxgA5xydpPn1VbPj+TPkYJEIKOuKHMS4frAOsKykdm0P6OQ1s7PjtU1
	 511Dwtk5lfeipANANOQBXTgMplEJ8qAIntvtPv2Wm1kyttlNkX8ayF2zyXlFVw/4YJIsK
	 6OsLHqLeFBHoLl0fGZFfvAk8v84voMcllHsj/nJIfNfshhexUva7pFeGlT9hspv38pgnh
	 NZB/FpoH/GzOECalKdO7gmyTDjbAcPaH9z9sTDNWdWt6c2imYz1u1XjMeF6vW+/YLVA9W
	 Niup6wUIMyOBn+9bjMgkR+TMoDmtlUjsCYciY1RTIAx/eVamfdngV9QoXhr9fluWQdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234585;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4bqOtIw5b/wAJ847ZS/whXNtgoHEUdIeIdZYD4XEuUs=;
	b=Alk8Op68TAnZCjFP+7CtXXoWXAUpNrM6aIY3GAJAc6dFa/jqTaNtb3gfD8wozXzKLonj
	 7VZWHvYZ80FnKQotaqT1uAwd9X6tEAxezojFYIi7XYBCE2GHXoAaZHRQ3woPW8LWnY352
	 JrNw0YweFYTxqNO2ZuUlJ/gcadXiPIrU6r6xVJi5T1VNomU599XeRqcvryipEPhltLpMk
	 +YODjAeyLWdcR3pXw9fzchm213PpkTSogExXyikLGQVXWKjkBPZ9/NP2KglTTtrEyQhq5
	 fQxJ6teSjMRxSPJ8f3tQi54FFo4i9/CLwWFliKEAfbSYp/STLer1+KIjWwWNQLDHD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVKwP0Ui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265E4606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 21:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVKwP0Ui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EEE81F000D9;
	Fri, 25 Dec 2026 21:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798234584;
	bh=4bqOtIw5b/wAJ847ZS/whXNtgoHEUdIeIdZYD4XEuUs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EVKwP0Uidnesinqj5v3ijX68Wr31blB+SYG982qX8eRg4p5RxEVwvVoccLOuouhmg
	 ngxXu/NGmdLVJQvv4hEzwiLE5WN+HoORim60oINgnJZb7NiPkc+QNS/k0xOxQTE9n8
	 3Jzf7CPQUbRCQofMbViMv5XahGOgajR7zXnXvtVQiEpEx/tLmotD4NmpbV6Q5mZk1H
	 /inPdzkZ1wZ8xUw8dX7f2FrdpsF6oQlgu63YxAxWmKYV8DL4q4D0QBRUQGq3QOwZXc
	 ldCftf+Vv+5yfhRoJPVBSQEQ/wt1We62lNCKfgI60bUCgRiFtzc+ss+xzUIl4jsvOt
	 3zSftqmwmur+g==
Subject: Re: [PATCH mptcp-next v10 1/2] mptcp: sched: add subflow avoid flag
 for BPF schedulers
From: netdev-bot+sashiko@kernel.org
To: kalpan.jani@mpiricsoftware.com
Cc: mptcp@lists.linux.dev, shardul.b@mpiricsoftware.com, janak@mpiric.us,
 kalpanjani009@gmail.com, kuba@kernel.org
Date: Fri, 25 Dec 2026 21:36:23 +0000
Message-ID: <179823458389.3131.551074474550768862@kernel.org>
In-Reply-To: <20261224083732.3480622-2-kalpan.jani@mpiricsoftware.com>
References: <20261224083732.3480622-2-kalpan.jani@mpiricsoftware.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 5 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mptcp_sched_get_subflow_state() (net/mptcp/sched.c) treats any
  scheduled, non-avoided subflow as ELIGIBLE without checking that it…
- [Medium] When a custom BPF scheduler returns success with only avoided
  subflows scheduled, mptcp_sched_get_send() and…
- [Medium] The patch ranks 'avoid' against backup priority in two
  contradictory ways.
- [Medium] mptcp_sched_get_send() and mptcp_sched_get_retrans()
  (net/mptcp/sched.c) now drop a non-zero error returned by the BPF…
- [Medium] mptcp_subflow_get_send() (net/mptcp/protocol.c) falls back to
  an avoided subflow only when no non-avoided candidate was recorded.
- [Medium] mptcp: redundant subflow scans and double scheduling in
  mptcp_sched_get_*()
- [Low] The kernel now emits MPTCP_SUBFLOW_FLAG_AVOID (_BITUL(9)) in
  MPTCP_SUBFLOW_ATTR_FLAGS, but the in-tree diag tool…
- [Low] The new code can revoke a scheduled avoided subflow
  (mptcp_sched_clear_scheduled(), called from mptcp_sched_get_send() and…
- [Low] mptcp: u32 avoid arg in mptcp_subflow_set_avoid() and duplicated
  sched logic

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  mptcp_sched_get_send() (net/mptcp/sched.c) returns 0 when a custom…

--

mptcp: sched: add subflow avoid flag for BPF schedulers

This commit adds an avoid flag to MPTCP subflows, with a kfunc that lets BPF
packet schedulers set it. The default send and retransmission pickers now
prefer non-avoided subflows, and the scheduler wrappers filter the result of
custom schedulers in the same way. The flag is also reported through MPTCP
diagnostics.

> diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
> index 59b123215b4b1..e0c0cdd296fd1 100644
> --- a/net/mptcp/diag.c
> +++ b/net/mptcp/diag.c
> @@ -55,6 +55,8 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
>  		flags |= MPTCP_SUBFLOW_FLAG_BKUP_LOC;
>  	if (READ_ONCE(sf->fully_established))
>  		flags |= MPTCP_SUBFLOW_FLAG_FULLY_ESTABLISHED;
> +	if (READ_ONCE(sf->avoid))
> +		flags |= MPTCP_SUBFLOW_FLAG_AVOID;

[Severity: Low]
Should tools/testing/selftests/net/mptcp/mptcp_diag.c be updated as well?

It keeps a private copy of the MPTCP_SUBFLOW_FLAG_* list, and both that list
and the decoder in print_subflow_info() stop at bit 8:

	if (flags & MPTCP_SUBFLOW_FLAG_MAPVALID)
		*cap++ = 'v';

When subflow_get_info() sets the new bit 9, the tool prints the same flags
for an avoided subflow as for one that is not avoided.

>  	if (sf->conn_finished)
>  		flags |= MPTCP_SUBFLOW_FLAG_CONNECTED;
>  	if (sf->map_valid)
> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index abaacbfbf07ca..cb1dce3e8220a 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1726,17 +1730,29 @@ struct sock *mptcp_subflow_get_send(struct mptcp_sock *msk)

[ ... ]

> +	/*
> +	 * Prefer non-avoided subflows within the selected active/backup
> +	 * class. Use avoided subflows only when no preferred candidate exists.
> +	 */
> +	ssk = send_info[SSK_MODE_ACTIVE][0].ssk;
> +	if (!ssk)
> +		ssk = send_info[SSK_MODE_ACTIVE][1].ssk;

[Severity: Medium]
Is the ordering between avoid and backup meant to differ between the default
pickers and the filter in mptcp_sched_get_subflow_state()?

Take an active non-backup subflow A with avoid set, and an active backup
subflow B without it.

Here nr_active is 1, so the backup entries are not promoted and A is picked.
mptcp_subflow_get_retrans() also returns A, through pick[1], before it looks
at backup[0].

If a BPF scheduler schedules both A and B, the filter in net/mptcp/sched.c
does not look at backup status:

	if (eligible && avoided) {
		mptcp_for_each_subflow(msk, subflow) {
			if (READ_ONCE(subflow->scheduled) &&
			    READ_ONCE(subflow->avoid))
				mptcp_subflow_set_scheduled(subflow, false);

That unschedules A and sends only on the backup B, which is the opposite
order. The field comment in struct mptcp_subflow_context, "skip subflow if
possible", matches only the filter.

Which of the two orders is intended?

>  
>  	/* According to the blest algorithm, to avoid HoL blocking for the
>  	 * faster flow, we need to:
> @@ -1749,7 +1765,6 @@ struct sock *mptcp_subflow_get_send(struct mptcp_sock *msk)
>  	 * the queued mem, which basically ensure the above. We just need
>  	 * to check that subflow has a non empty cwin.
>  	 */
> -	ssk = send_info[SSK_MODE_ACTIVE].ssk;
>  	if (!ssk || !sk_stream_memory_free(ssk))
>  		return NULL;

[Severity: Medium]
Can mptcp_subflow_get_send() return NULL here while an avoided subflow still
has free send memory?

The avoided entry is used only when no non-avoided candidate was recorded. If
non-avoided subflow A has sk_wmem_queued >= sk_sndbuf and avoided subflow B
has space, A is taken, sk_stream_memory_free() fails on A, and B is never
tried.

A BPF scheduler can reach this when it picks B because A is full:

mptcp_sched_get_send()
  msk->sched->get_send()             schedules only B, returns 0
  mptcp_sched_clear_scheduled()      drops B
  mptcp_sched_default_get_send()
    mptcp_subflow_get_send()         selects A, returns NULL
    return -EINVAL

__mptcp_push_pending() then breaks out of its loop, so sending waits until A
drains or is marked stale.

Before this patch a single minimum linger time covered all active subflows,
so a NULL return meant waiting for the one with the shortest flush time. With
one minimum per bucket, A can have a much longer linger time than B.

Should the avoided candidate be tried when the preferred one has no memory?

[ ... ]

> diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
> index 1e59072d478c9..bc991321dafd3 100644
> --- a/net/mptcp/sched.c
> +++ b/net/mptcp/sched.c
> @@ -165,13 +165,68 @@ void mptcp_subflow_set_scheduled(struct mptcp_subflow_context *subflow,

[ ... ]

> +static enum mptcp_sched_subflow_state
> +mptcp_sched_get_subflow_state(struct mptcp_sock *msk)
>  {
>  	struct mptcp_subflow_context *subflow;
> +	bool avoided = false;
> +	bool eligible = false;
> +
> +	mptcp_for_each_subflow(msk, subflow) {
> +		if (!READ_ONCE(subflow->scheduled))
> +			continue;
> +
> +		if (READ_ONCE(subflow->avoid))
> +			avoided = true;
> +		else
> +			eligible = true;
> +	}
> +
> +	if (eligible && avoided) {
> +		mptcp_for_each_subflow(msk, subflow) {
> +			if (READ_ONCE(subflow->scheduled) &&
> +			    READ_ONCE(subflow->avoid))
> +				mptcp_subflow_set_scheduled(subflow, false);
> +		}
> +	}

[Severity: High]
Can this drop the only subflow that is able to transmit?

A scheduled, non-avoided subflow counts as eligible without any
mptcp_subflow_active() check, and every avoided subflow is then unscheduled.

Consider a BPF scheduler that marks established subflow B as avoided and
schedules every subflow, as bpf_red_get_send() does in the selftests:

	bpf_for_each(mptcp_subflow, subflow, (struct sock *)msk)
		mptcp_subflow_set_scheduled(subflow, true);

If subflow A is joining at that point, __mptcp_subflow_connect() has already
added it to conn_list before the non-blocking kernel_connect(), so the
scheduler sees it in TCP_SYN_SENT. The filter keeps A and clears B.

Does __mptcp_push_pending() then loop without terminating?

__mptcp_push_pending()
  mptcp_sched_get_send()             returns 0, only A scheduled
  lock_sock(A)
  __subflow_push_pending()
    mptcp_sendmsg_frag()             -EAGAIN, __tcp_can_send() is false

TCP_SYN_SENT is not in the state mask that decrements push_count:

	if (ret != -EAGAIN ||
	    (1 << ssk->sk_state) &
	     (TCPF_FIN_WAIT1 | TCPF_FIN_WAIT2 | TCPF_CLOSE))
		push_count--;

The send head is unchanged and push_count stays at 1, so the loop repeats
with the msk and subflow socket locks held. Since ssk equals prev_ssk on each
later pass, the lock on A is never released, the SYN-ACK stays in its
backlog, and A cannot leave TCP_SYN_SENT.

Before this patch B stayed scheduled, so data progressed on B and switching
between the two subflows released the lock on A.

If A is closing instead, nothing is sent. If A is stale, the data goes only
to A.

[ ... ]

> @@ -182,34 +237,82 @@ int mptcp_sched_get_send(struct mptcp_sock *msk)
>  		return -EINVAL;
>  	}
>  
> -	mptcp_for_each_subflow(msk, subflow) {
> -		if (READ_ONCE(subflow->scheduled))
> -			return 0;
> +	state = mptcp_sched_get_subflow_state(msk);
> +	if (state == MPTCP_SCHED_SUBFLOW_ELIGIBLE)
> +		return 0;
> +
> +	if (state == MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY) {
> +		mptcp_sched_clear_scheduled(msk);
> +		return mptcp_sched_default_get_send(msk);
>  	}

[Severity: Low]
Is there a reason for avoid to be a u32 here rather than a bool?

mptcp_subflow_set_scheduled(), just above and registered right next to
this one in bpf_mptcp_common_kfunc_ids, takes a bool for the bool field
subflow->scheduled. subflow->avoid is also a bool, and the u32 is only
reduced to one with !!avoid. BPF schedulers will call both kfuncs side
by side, so it would be better to have matching signatures before
programs start to depend on this one.

The prototype in net/mptcp/protocol.h could also sit next to the one for
mptcp_subflow_set_scheduled(), instead of between
mptcp_subflow_set_active() and mptcp_subflow_active().

On the structure of the rest of this file, mptcp_sched_get_send() and
mptcp_sched_get_retrans() now carry the same sequence twice: check the
state, call the scheduler, check the state again, then handle the
avoided-only case. They differ only in the callbacks used. Any fix to
that logic has to be made in both places, and the dropped callback error
in the MPTCP_SCHED_SUBFLOW_ELIGIBLE case is already present in both.

Could the common part be moved to a helper?

[Severity: Low]
What happens to an MPTCP_DELEGATE_SEND action that is already pending for a
subflow unscheduled here?

mptcp_sched_clear_scheduled() clears only the scheduled flag. If
__mptcp_subflow_push_pending() had delegated a send to avoided subflow B, and
another CPU then takes the msk and selects a non-avoided subflow, the
delegated bit on B stays set.

mptcp_subflow_process_delegated() later calls
__mptcp_subflow_push_pending(sk, ssk, true), which pushes on B without
checking scheduled or avoid:

	if (first) {
		mptcp_subflow_set_scheduled(subflow, false);
		ret = __subflow_push_pending(sk, ssk, &info);

Can this send a burst on an avoided subflow after another one was chosen in
its place? The matching block in mptcp_sched_get_retrans() revokes the
selection in the same way.

>  
>  	if (msk->sched == &mptcp_sched_default || !msk->sched)
> +		err = mptcp_sched_default_get_send(msk);
> +	else
> +		err = msk->sched->get_send(msk);
> +
> +	state = mptcp_sched_get_subflow_state(msk);
> +	if (state == MPTCP_SCHED_SUBFLOW_ELIGIBLE)
> +		return 0;

[Severity: Medium]
Does the default scheduler need the second call to
mptcp_sched_get_subflow_state() after this?

mptcp_subflow_get_send() already takes subflow->avoid into account, and
mptcp_sched_default_get_send() schedules at most one subflow. For the
default scheduler the second call therefore never changes the scheduled
flags, and the function always ends up returning err. It still walks the
whole conn_list, on each pass of the __mptcp_push_pending() and
__mptcp_subflow_push_pending() loops, including when no subflow can be
selected.

That is an extra list walk in the transmit path of every MPTCP
connection, even when no BPF scheduler is in use. Before this patch the
default case returned directly:

	if (msk->sched == &mptcp_sched_default || !msk->sched)
		return mptcp_sched_default_get_send(msk);

Could that be kept, so that only custom schedulers go through the second
check? mptcp_sched_get_retrans() has the same extra walk after
mptcp_sched_default_get_retrans().

The custom scheduler path also gets more expensive. When a BPF scheduler
selects only avoided subflows, conn_list is walked by the first state
check, the second state check, mptcp_sched_clear_scheduled() and
mptcp_subflow_get_send(), on top of any walk done by the BPF program.
Two schedulers run for one burst, and the second one does a div_u64()
for each active subflow with a non-zero pacing rate.

Can some of these passes be merged or avoided?

[Severity: Medium]
Is it intentional that an error from msk->sched->get_send() is dropped here?

If the callback returns non-zero but a non-avoided subflow is scheduled, err
is never looked at and the function returns 0. Previously the value was
propagated:

	return msk->sched->get_send(msk);

The avoided-only branch below still honours err, so the two cases are
handled differently. mptcp_sched_get_retrans() has the same early return for
both get_retrans() and its get_send() fallback.

__mptcp_push_pending() and __mptcp_retrans() rely on a non-zero return to
stop, so data can now be sent after the scheduler returned an error.

If the scheduled subflow is in TCP_SYN_SENT and the callback returns an error
on every call, could __mptcp_push_pending() also lose its only exit? The
-EAGAIN from mptcp_sendmsg_frag() does not decrement push_count in that
state.

> +
> +	if (state == MPTCP_SCHED_SUBFLOW_AVOIDED_ONLY) {
> +		if (err) {
> +			mptcp_sched_clear_scheduled(msk);
> +			return err;
> +		}
> +
> +		if (msk->sched == &mptcp_sched_default || !msk->sched)
> +			return 0;
> +
> +		mptcp_sched_clear_scheduled(msk);
>  		return mptcp_sched_default_get_send(msk);

[Severity: Medium]
Should a successful avoided-only selection from a custom scheduler be
replaced by the default scheduler's result when there is no non-avoided
alternative?

If every subflow is avoided, the scheduler's choice is cleared and
mptcp_sched_default_get_send() decides instead. The choice is not restored if
the default returns -EINVAL. A redundant selection of several subflows also
becomes a single subflow.

The same code in mptcp_sched_get_retrans() can suppress a reinjection.
mptcp_subflow_get_retrans() skips subflows with outstanding TCP data, and it
accepts an idle backup only under this condition:

	if (min_stale_count > 1) {

If the scheduler picks an idle avoided backup while a busy non-backup subflow
has a stale_count of 0, the default returns -EINVAL and __mptcp_retrans()
breaks out without sending anything.

The check at the top of both functions does the same for a leftover
avoided-only selection, without calling the custom scheduler at all.

The commit message says:

  "Preserve fallback behaviour when no alternative subflow is available."

Could the scheduler's selection be kept in that case, or the override be
described in the commit message?

> -	return msk->sched->get_send(msk);
> +	}
> +
> +	return err;
>  }

[Severity: High]
This is a pre-existing issue, but can mptcp_sched_get_send() report success
here with no subflow scheduled?

If a custom get_send() returns 0 without scheduling anything, the state is
MPTCP_SCHED_SUBFLOW_NONE, err is 0, and this returns 0. The bpf_bkup selftest
scheduler does that when every subflow has both backup and request_bkup set.

__mptcp_check_push() can then reach this loop in softirq context, with the
msk data lock held:

net/mptcp/protocol.c:__mptcp_subflow_push_pending() {
	...
	while (mptcp_send_head(sk) && keep_pushing) {
		...
		if (mptcp_sched_get_send(msk))
			goto out;
	...
}

No scheduled subflow is found, so keep_pushing stays true, the send head does
not change, and the loop does not end.

The previous code returned the callback's 0 directly, with the same result.
Since the new code already computes the none state, could it return an error
when that state is seen with err == 0?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224083732.3480622-1-kalpan.jani%40mpiricsoftware.com
