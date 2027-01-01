Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797365;
	b=0H76Bay4sU5S/aKyOzCe1VUE1YBcRSN9lbice+qOoIm4kpZg0NKaOdMHQttnGXZT27UU
	 NTM1z1XFRzUGBzgKyu08VoGL2d8zco3jBl/vJpKKSqEDWbTXiDDvPCUY3x14/LViVlOWq
	 VWJPswHaN5mTZjIkEow4/0JucJ5FvqWRrcSLdThvdvUHpx5oMyK6wFnL+PbcHcJVUUfSh
	 himpcCooJqncvIEn7VItviaObFGxnnYyKHlFwd64pdY6QPTcPN7EA+uKQcNW/XSulFLeK
	 8V7H25QxpAAt2ujw/5Mc1s1G2lxfiG7nJRciUkbSFOXMZ43eIKe/Q0f0u245xYfDsJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797365;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gvC1Hux62k0vxEeMfK03zx/w85IiLyB8DHHkBYUeq1M=;
	b=Zl7RXzMJBpJpQb7t0SRW071FcvswSmJ9twn+jSEhVs6jERigD0uvVwACA2X3Bquod2ch
	 47Ciz0R7Frrv58W5BwkCN1L3VWHQBtA95HPH0Va7dxIaba3Ccg5rmUtHqikVcZ7yZVO7c
	 1Dg65kXBLVf41MIATKxiMt7gtGc2fpce1ePCxK/rUTL48qWQgBERd3UZqGtCeXa3oigUi
	 Nvh3LZlq+ssriD5/h6EbNIzkvv5I4lO7whYM8RaV3q6HV4DvqF+Fz9qI3s8ROY4AiW5Eq
	 BFqgpScggtSlMhiNRW110Lg9GAVqyDvaDebL2q+548D7ytaxllYTmBiEVwb5Bao49/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EWRixJ/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBEF606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWRixJ/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D021F000C4;
	Fri,  1 Jan 2027 09:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797365;
	bh=gvC1Hux62k0vxEeMfK03zx/w85IiLyB8DHHkBYUeq1M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EWRixJ/UZJc2kHCSBfo1NCxC3g6zbVBFwmefFjJJWrR0X5CBniHwkidat78n9cmkW
	 FT7Xdy3smJs9Uqq0bZvvIoLXXob9brFbR3zOiwBnqEe1iGcoVVDu30q4QKb/DjlOc2
	 93s1rbtnNEGXLwoWlq2Y1ueL+YhVSCr4zw/m2ML7SPyX97g1H6WCQVnLNLCtlv6bvt
	 3xLN/BC1KK+CknRz4Tqh5XHXmkhCECmr3AEik8FTNewgqFWU0duBVJi68TClD4EApc
	 r5gUgJoLcj3R9XBprE96tCPSnPhBSSeDr/lJ/9po8Zscg60X0LgMk7qC9jGOtyxGW/
	 3sxe/FF03BRGw==
Subject: Re: [PATCH mptcp-net mptcp-next v9 02/13] mptcp: pm: kernel: C-flag:
 use announced endp
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:05 +0000
Message-ID: <179879736507.3131.12035081786836870112@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-2-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-2-1d4dd1835388@kernel.org>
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

Critical: 0 · High: 0 (1) · Medium: 3 (2) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Widening mptcp_pm_add_addr_c_flag_case() also widens the early
  exit in mptcp_pm_create_subflow_or_signal_addr(), which uses the same…
- [Medium] The new `add_addr_accepted == 0` alternative in
  mptcp_pm_add_addr_c_flag_case() relies on a counter that…
- [Medium] fill_local_addresses_vec_c_flag() clears the id_avail_bitmap
  bit of each 'subflow' endpoint it visits before checking that the…
- [Low] The commit message says the C-flag special case is extended to
  when "no ADD_ADDR has been accepted yet", and that "the first ADD_ADDR…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the u8 counter
  msk->pm.add_addr_accepted can be wrapped by a remote peer, which can…
- [Medium] This problem wasn't introduced by this patch, but the
  `local_addr_used == 0` alternative in mptcp_pm_add_addr_c_flag_case()…
- [Medium] This problem wasn't introduced by this patch, but an ADD_ADDR
  admitted through the C-flag case can exceed limit_extra_subflows.
- [Low] This problem wasn't introduced by this patch, but the comment
  above the fill_local_addresses_vec() call in…
- [Low] This problem wasn't introduced by this patch, but
  fill_local_addresses_vec_c_flag() reads entry->flags with plain loads…

--

mptcp: pm: kernel: C-flag: use announced endp

This commit extends the C-flag special case, which accepts an ADD_ADDR even
with a zero acceptance limit, to connections where a 'signal subflow'
endpoint was already marked as used when it was announced. The case now also
applies while add_addr_accepted is 0, and
fill_local_addresses_vec_c_flag() walks all the 'subflow' endpoints instead
of only the ones still marked as available.

> When the other peer does not accept joins to its initial address and
> port (C-flag), and with the default limits -- accepting no ADD_ADDR --
> the first ADD_ADDR is accepted, to use the 'subflow' endpoints with it.

[ ... ]

> Also support this special case when no ADD_ADDR has been accepted yet,
> and then look at all the 'subflow' endpoints, including the ones that
> have already been announced.

[Severity: Low]
Is "no ADD_ADDR has been accepted yet" accurate here? The new test in
mptcp_pm_add_addr_c_flag_case() (net/mptcp/protocol.h) is:

	msk->pm.add_addr_accepted == 0

but that field is a live counter, which mptcp_pm_nl_rm_addr() in
net/mptcp/pm_kernel.c decrements when the peer sends an RM_ADDR:

	if (--msk->pm.add_addr_accepted < limit_add_addr_accepted)

With limit_add_addr_accepted == 0, a peer sending ADD_ADDR, RM_ADDR, then
another ADD_ADDR would now get the later one accepted as well, and this can
repeat for the life of the connection.

Before the patch, that later ADD_ADDR was only echoed once a non-ID0
'subflow' endpoint had been used.

The comment in fill_local_addresses_vec() also still says "accept one
ADD_ADDR".

If this is intended, could the commit message and that comment describe it?
Otherwise, should the code track whether an ADD_ADDR was ever accepted?

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 8cb5c7771eceb..76f07a510dc7f 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c

[ ... ]

> @@ -595,28 +593,32 @@ fill_local_addresses_vec_c_flag(struct mptcp_sock *msk,

[ ... ]

> -		/* Increment before checking families, similar to non C-flag */
> -		msk->pm.local_addr_used++;
> +		/* Already marked as used if announced: also a 'signal' endp */
> +		if (__test_and_clear_bit(entry->addr.id,
> +					 msk->pm.id_avail_bitmap) && !is_id0)
> +			msk->pm.local_addr_used++;
>  
> -		if (!mptcp_pm_addr_families_match(sk, &local->addr, remote))
> +		if (is_id0 ||
> +		    !mptcp_pm_addr_families_match(sk, &entry->addr, remote))
>  			continue;

[Severity: Medium]
Can this prevent a 'signal subflow' endpoint from ever being announced?

In fill_local_addresses_vec_c_flag() (net/mptcp/pm_kernel.c), the
id_avail_bitmap bit is cleared before the address family is checked.
select_signal_address() uses the same bitmap to find the endpoints still to
be announced:

	if (!test_bit(entry->addr.id, msk->pm.id_avail_bitmap))
		continue;

With the widened condition in mptcp_pm_add_addr_c_flag_case(), this function
can now run between two announcements. For example, with a C-flag peer,
limit_add_addr_accepted == 0, and two non-initial v4 'signal subflow'
endpoints A and B:

  - A is announced, local_addr_used is 1, and B waits for the echo of A
  - a v6 ADD_ADDR from the peer arrives before that echo
  - the bit of B is cleared and local_addr_used is incremented, but the
    families don't match, so no subflow is created
  - A is echoed, and select_signal_address() skips B

B is then not announced on this connection, unless the endpoint is removed
and added again.

Before the patch, local_addr_used == 1 meant that this ADD_ADDR was only
echoed, and B was announced afterwards.

>  
> +		local = &locals[i];
> +		local->addr = entry->addr;
> +		local->flags = entry->flags;

[Severity: Low]
This isn't a bug introduced by this patch, but is there an unannotated data
race on entry->flags here?

fill_local_addresses_vec_c_flag() (net/mptcp/pm_kernel.c) reads entry->flags
with plain loads under rcu_read_lock() and the pm.lock of the msk, while
mptcp_pm_nl_set_flags() modifies the published entry in place under
pernet->lock:

	entry->flags = (entry->flags & ~mask) | (local->flags & mask);

These locks do not exclude each other. If a netlink request changes the
backup flag while the worker handles a C-flag ADD_ADDR, the change may or may
not be seen in local->flags, which __mptcp_subflow_connect() then uses to set
subflow->request_bkup.

The old loop did the same plain reads via select_local_address(), and the
other endpoint walkers in pm_kernel.c do so too.

> +		local->ifindex = entry->ifindex;

[Severity: Low]
This is a pre-existing issue, but the comment above the
fill_local_addresses_vec() call in mptcp_pm_nl_add_addr_received()
(net/mptcp/pm_kernel.c) doesn't seem to match what is done here:

	/* connect to the specified remote address, using whatever
	 * local address the routing configuration will pick.
	 */

That only describes the fill_local_address_any() fallback. The C-flag,
fullmesh and laminar paths select configured endpoints, and
__mptcp_subflow_connect() binds to the selected address and interface.

Could this comment be updated to cover the endpoint-based cases?

> +
>  		msk->pm.extra_subflows++;
>  		i++;

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 9b0abbc6ad4ce..f6074729aa830 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1317,7 +1317,8 @@ static inline void mptcp_pm_close_subflow(struct mptcp_sock *msk)
>  static inline bool mptcp_pm_add_addr_c_flag_case(struct mptcp_sock *msk)
>  {
>  	return READ_ONCE(msk->pm.remote_deny_join_id0) &&
> -	       msk->pm.local_addr_used == 0 &&
> +	       (msk->pm.local_addr_used == 0 ||
> +		msk->pm.add_addr_accepted == 0) &&

[Severity: Medium]
Does widening mptcp_pm_add_addr_c_flag_case() (net/mptcp/protocol.h) also
suppress valid fullmesh joins to non-zero remote IDs?

The same helper is used for the early exit in
mptcp_pm_create_subflow_or_signal_addr() (net/mptcp/pm_kernel.c):

	/* No need to try establishing subflows to remote id0 if not allowed */
	if (mptcp_pm_add_addr_c_flag_case(msk))
		goto exit;

With the C-flag set, limit_add_addr_accepted == 0 and free subflow slots, the
whole creation loop is now skipped as long as no ADD_ADDR has been accepted,
even if local_addr_used > 0. For example:

  - a 'signal subflow' endpoint A has been announced, local_addr_used is 1
  - the peer joins from a non-zero ID X, add_addr_accepted stays at 0
  - a 'subflow fullmesh' endpoint B is added on the established connection

Before the patch, the loop selected B, fill_remote_addresses_fullmesh()
returned X, and an MP_JOIN was sent. Now the function jumps to exit and no
subflow is created.

The comment above the check only justifies skipping remote ID 0, which
fill_remote_addr() and fill_remote_addresses_fullmesh() already filter out
when the C-flag is set.

Should this caller keep the previous condition?

[Severity: Medium]
Could a second ADD_ADDR get through while the first one is still being
processed?

mptcp_pm_nl_add_addr_received() (net/mptcp/pm_kernel.c) only increments
add_addr_accepted after having released pm.lock for the connects:

	spin_unlock_bh(&msk->pm.lock);
	for (i = 0; i < nr; i++)
		if (__mptcp_subflow_connect(sk, &locals[i], &remote) == 0)
			sf_created = true;
	spin_lock_bh(&msk->pm.lock);

	if (sf_created) {
		/* add_addr_accepted is not decr for ID 0 */
		if (remote.id)
			msk->pm.add_addr_accepted++;

Take a C-flag peer, limit_add_addr_accepted == 0, limit_extra_subflows == 2,
and one non-ID0 'subflow' endpoint. If a second ADD_ADDR is received during
the connect loop:

softirq
mptcp_pm_add_addr_received()
   mptcp_pm_add_addr_c_flag_case()     <- add_addr_accepted still 0: true
   mptcp_pm_schedule_work(msk, MPTCP_PM_ADD_ADDR_RECEIVED)

worker, next run
mptcp_pm_nl_add_addr_received()
   fill_local_addresses_vec()          <- c_flag_case is now false
      fill_local_address_any()

An unexpected subflow is then created to the second address, although
limit_add_addr_accepted is 0. With fullmesh or laminar endpoints, the
corresponding path is taken instead of fill_local_address_any().

Before the patch, local_addr_used was incremented under pm.lock before the
lock was released for the connects, so the special case was closed in time.

Would it make sense to record under pm.lock, before the connects, that the
single C-flag ADD_ADDR is being consumed, or to re-validate the acceptance in
the worker?

[Severity: Medium]
This is a pre-existing issue, but is local_addr_used == 0 enough on its own
to keep the exception active in mptcp_pm_add_addr_c_flag_case()
(net/mptcp/protocol.h) after an ADD_ADDR has been accepted?

Whenever local_addr_used is still 0, several distinct ADD_ADDRs can be
accepted, up to limit_extra_subflows, although limit_add_addr_accepted is 0
and the comment in fill_local_addresses_vec() says:

	/* Special case: peer sets the C flag, accept one ADD_ADDR if default
	 * limits are used -- accepting no ADD_ADDR -- and use subflow endpoints
	 */

This seems to happen when:

  - the only endpoint used is a 'subflow fullmesh' one matching the initial
    subflow, because fill_local_addresses_vec_fullmesh() does not count ID 0
  - the endpoints used are 'laminar' or 'fullmesh' without the 'subflow' flag
  - the last used 'subflow' endpoint is removed after an ADD_ADDR was
    accepted, because __mark_subflow_endp_available() decrements
    local_addr_used

[Severity: High]
This isn't a bug introduced by this patch, but can a remote peer wrap the u8
add_addr_accepted counter via this same local_addr_used == 0 alternative, and
then trigger the warning in mptcp_pm_nl_rm_addr() (net/mptcp/pm_kernel.c)?

	if (rm_id && !WARN_ON_ONCE(msk->pm.add_addr_accepted == 0)) {

In the C-flag case with limit_add_addr_accepted == 0, ADD_ADDRs are accepted
whatever the value of add_addr_accepted, as long as local_addr_used is 0. It
stays at 0 when the subflows come from a 'laminar' endpoint without the
'subflow' flag, or from a 'fullmesh' endpoint that is also the endpoint of
the initial subflow.

With one of these configurations, a malicious peer could:

  - send an ADD_ADDR: mptcp_pm_nl_add_addr_received() increments
    add_addr_accepted, with no upper bound
  - reset the new subflow: extra_subflows is decremented, but not
    add_addr_accepted
  - repeat until the counter wraps from 255 to 0, with the last subflow still
    open
  - send an RM_ADDR for the remote ID of that subflow

With panic_on_warn, this would be a remote denial of service. This path comes
from reading the code, it has not been reproduced.

>  	       mptcp_pm_get_limit_add_addr_accepted(msk) == 0 &&
>  	       msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk);

[Severity: Medium]
This is a pre-existing issue, but can an ADD_ADDR admitted through the C-flag
case exceed limit_extra_subflows?

mptcp_pm_add_addr_received() (net/mptcp/pm.c) checks for a free slot via this
condition when queuing the ADD_ADDR, but does not reserve it. A
peer-initiated MP_JOIN can then take the last slot before the worker runs:

mptcp_pm_add_addr_received()
   mptcp_pm_add_addr_c_flag_case()     <- extra_subflows == limit - 1: true
   mptcp_pm_schedule_work(msk, MPTCP_PM_ADD_ADDR_RECEIVED)

mptcp_pm_allow_new_subflow()
   ++pm->extra_subflows                <- limit reached

worker
mptcp_pm_nl_add_addr_received()
   fill_local_addresses_vec()          <- c_flag_case is now false
      fill_local_address_any()
         msk->pm.extra_subflows++      <- limit not checked

Without fullmesh or laminar endpoints, another connection is then attempted
above the limit, from a source address picked by the routing instead of the
'subflow' endpoints.

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
