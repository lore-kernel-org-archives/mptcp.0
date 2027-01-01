Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797367;
	b=DEkUsN7rX4z+hjFzAL1kDeTaiB5enyYG4xWfvODrLxzhCwY66dFPLVyOOXxZ4cR2xQ0z
	 K8zIkKrkhdvAj4jW9cjrh9sr4e+r+tFz7TuM5UHfJwnfpn6aSmMv/Xdc5t6YU0YrvMFHG
	 NvwG+Y0FCE3RCLtNoEv2HMq4pGQt0p+MDHYdrxjhkO4d+SqH9yUJagXcYs4u01JZG4qhD
	 6c2vzIMCgn4W02SFxlkvs887SdJC+Tdghp8EJPy+1mjtuD1Ou1QkW1xUH5kCqk7c//9vA
	 gVTHcG8otIUKO9e9GJFwLQ8MMNqnbdkXFwVTJSW9A/rR7qekVLOT0ACitbkUaf+8pKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797367;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FUKDOVRD0D5ilnQ6gJkc9HdKrBSVN/ovLPaEH/kvAvE=;
	b=uA5/w4fv97jZWiyZYFht0z0vjmThV66EyN7a/BOsB0WxBpKXkNSTYEszbITPkik7cc+P
	 c7xUxT1h5T/3Wse+SwX/WywMDa0UwK5sytjx/kgh62++nCQzIpbBWyLvyTaiURUIrHl6U
	 qRc8l4zxlBcUp27MCMuBl2s4TncV8ZolDrn+N1cxi43BRYBEZSl08P8jExPhEOmM07DjD
	 mTm07qrd4T/xcZxGDQ7un8zQlc2nthFvvn/iyoxz8jDEBVf4d/iDSVjSN43k/zl8v03pl
	 R/t5JNcbGOZ6EDl5U4/rFmqvB9RThIQ/UtikH5rYAbWPpkvsil6bOQgxl48ylYks2/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsXM3gbi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEBC606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsXM3gbi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1101F000D3;
	Fri,  1 Jan 2027 09:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797367;
	bh=FUKDOVRD0D5ilnQ6gJkc9HdKrBSVN/ovLPaEH/kvAvE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nsXM3gbi/wpjhozNsUAXKBsOPwHeiFGNgvRdYHVsidf71UQSYJpUCWhwiDyjc1yoq
	 20E/mLshiAeVhh3H+kR3QDi9bdfGSG+ruN819WrRgmlBeIgtA8ntmZvLcXykQCwnHx
	 DtKTtAms8Sph7/YLIbR1W4mFbWQ2LnpNsienl/Qlj+ZX0OU8ZNlJZtPfI6WnsqAUJc
	 wz3H3chUEEGeFooKT6Lis3aUYLw/RnHHnc/ALROkSdnmP3y/3kYh9r7A+cUAOg80Ab
	 BdPO+ick7VdOepUyWCDmY9MrkgYAcVUGmRIRkxTpgll09g9otOLirv3VLcgrUYjter
	 TtOC4sGz7sVLQ==
Subject: Re: [PATCH mptcp-next v9 04/13] mptcp: check MP_JOIN port before
 getting an ID
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:06 +0000
Message-ID: <179879736674.3131.4237491492915968383@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-4-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-4-1d4dd1835388@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0 (4)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The ID exhaustion described in the commit message is still
  reachable by the same peer: the patch only closes the unannounced-port…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the two calls
  moved in subflow_check_req() (net/mptcp/subflow.c) can dereference a…
- [Medium] This problem wasn't introduced by this patch, but an MP_JOIN
  to an announced alternate port on the initial local IP address gets ID…
- [Low] The comment rewritten in subflow_ulp_clone()
  (net/mptcp/subflow.c) says the request's local ID is "set by…
- [Low] This problem wasn't introduced by this patch, but the MPTCP
  selftests do not cover the rejection of an MP_JOIN to an unannounced…
- [Low] This problem wasn't introduced by this patch, but the comment
  above subflow_req_create_thmac() (net/mptcp/subflow.c) says it will…
- [Low] This problem wasn't introduced by this patch, but the port check
  and the local ID lookup in subflow_check_req() (net/mptcp/subflow.c)…

--

mptcp: check MP_JOIN port before getting an ID

This commit moves the local ID lookup, and the backup flag lookup, from
subflow_token_join_request() to subflow_check_req(), after the port check.
An MP_JOIN to a port that has not been announced is then rejected before the
path manager can allocate a new ID for an unknown local address.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index dc4a73d7baffd..d6042b6b25ac5 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -281,6 +273,17 @@ static int subflow_check_req(struct request_sock *req,
>  			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINPORTSYNRX);
>  		}
>  

[Severity: Low]
This is a pre-existing issue, but could the rejection of an MP_JOIN to an
unannounced port be covered by the selftests?

In tools/testing/selftests/net/mptcp/mptcp_join.sh:chk_add_nr(), the "syn rx
port mismatch" check compares MPTcpExtMismatchPortSynRx with a value that is
always 0:

	local mis_syn_nr=0

This check would still pass if the port check in subflow_check_req() were
removed, or moved back after the ID allocation.

Could the reproducer described in the commit message be turned into a test?

> +		local_id = mptcp_pm_get_local_id(subflow_req->msk,
> +						 (struct sock_common *)req);

[Severity: High]
Can the same peer still use all the IDs by sending the MP_JOINs to the
connection's own port instead?

In that case, subflow_use_different_sport() is false in subflow_check_req()
and the port check is skipped. mptcp_pm_get_local_id() is then called for
each MP_JOIN SYN with a valid token, before the checks that can still reject
the join.

Without SYN cookies, these checks are only done on the 3rd ACK, in
net/mptcp/subflow.c:subflow_syn_recv_sock():

	if (!subflow_hmac_valid(subflow_req, &mp_opt)) {

followed by the subflow limit check. With SYN cookies, the limit is checked
in subflow_check_req(), but still after the allocation:

	if (!mptcp_can_accept_new_subflow(subflow_req->msk)) {

Nothing seems to give the ID back if the 3rd ACK is never sent, has an
invalid HMAC, or is refused because no more subflows are accepted.

With the in-kernel PM, each unknown local address adds an implicit endpoint
for the whole netns, in
net/mptcp/pm_kernel.c:mptcp_pm_kernel_get_local_id():

	ret = mptcp_pm_nl_append_new_local_addr(pernet, entry, false);

If the peer can reach at least 255 local addresses, as with the prefix used
in the commit message, mptcp_pm_nl_append_new_local_addr() then hits:

	if (pernet->endpoints == MPTCP_PM_MAX_ADDR_ID) {
		ret = -ERANGE;
		goto out;
	}

This is the error quoted in the commit message. With the userspace PM,
mptcp_pm_userspace_get_local_id() also appends an entry, but the effect is
limited to the connection.

The commit message says:

    Check the port first, not to modify the PM for a rejected MP_JOIN.

This looks broader than what the code does. The accepted port case is only
mentioned below the '---' line, which is dropped when the patch is applied.

That note also says the SYN cookies case is fixed by "mptcp: reject MP_JOIN
earlier". At the end of the series, only mptcp_subflows_allowed() is checked
before the allocation, and it does not look at whether the subflow limit has
been reached. Wouldn't such joins still use an ID, with or without SYN
cookies?

Could the implicit entry be added only once the HMAC and the limits have been
validated, or could implicit entries be bounded or released when the join does
not complete? If not, could the commit message say that only the unannounced
port case is covered?

[Severity: High]
This isn't a bug introduced by this patch, but can the two calls moved here
dereference a NULL msk->pm.ops if the MPTCP connection is being destroyed or
disconnected at the same time?

mptcp_pm_get_local_id() and mptcp_pm_is_backup() are called with only a
reference on the msk. In net/mptcp/pm.c, they end with:

	return msk->pm.ops->get_local_id(msk, &skc_local);

	return msk->pm.ops->get_priority(msk, &skc_local);

There is no lock, NULL check or RCU protection around these accesses.

In parallel, net/mptcp/protocol.c:mptcp_destroy_common() removes the token,
then destroys the PM. mptcp_pm_ops_release() clears the pointer without
waiting for users that already found the msk via its token:

CPU0 (softirq, SYN + MP_JOIN)      CPU1 (close, disconnect or worker)
mptcp_token_get_sock() -> msk
                                   mptcp_token_destroy(msk)
                                   mptcp_pm_destroy(msk)
                                     mptcp_pm_ops_release(msk)
                                       msk->pm.ops = NULL
mptcp_pm_get_local_id(msk)
  msk->pm.ops->get_local_id()

The reference keeps the msk memory valid, but it does not prevent
sk_prot->destroy() or mptcp_disconnect() from running.

The window is narrow, and the mptcp_subflows_allowed() check added later by
"mptcp: reject MP_JOIN earlier" narrows it further, but that check is not
synchronised with the teardown either.

Could msk->pm.ops be read once under RCU with a NULL check, and only be
released after a grace period?

[Severity: Medium]
This is a pre-existing issue, but does an MP_JOIN to an announced alternate
port on the initial local IP address get ID 0 here, instead of the ID of the
announced endpoint?

subflow_check_req() only gets a boolean from mptcp_pm_announced_has_ssk().
net/mptcp/pm.c:mptcp_pm_get_local_id() then compares the addresses without
the port, and returns before asking the PM:

	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
		return 0;

A signal endpoint with a specific port was however announced with its
non-zero ID. In
net/mptcp/pm_kernel.c:mptcp_pm_create_subflow_or_signal_addr(), the ID is
only reset without a port:

	if (endp_id == msk->mpc_endpoint_id && local.addr.port == 0)
		local.addr.id = 0;

ID 0 is then sent in the MP_JOIN SYN+ACK by mptcp_synack_options(), and
copied to the new subflow.

If the endpoint is later removed, wouldn't mptcp_pm_rm_addr_or_subflow() skip
this subflow, both on the peer side when receiving the RM_ADDR with the
announced ID, and for the local removal by ID?

The patch "mptcp: pm: kernel: use announced ID for initial addr:port" from
another series, mentioned in the notes, appears to address this case.

[Severity: Low]
This isn't a bug introduced by this patch, but can the userspace daemon
remove an announced address with a specific port between the port check and
this lookup in subflow_check_req()?

mptcp_pm_announced_has_ssk() releases pm.lock before returning. The address
and its announcement can then be removed by
net/mptcp/pm_userspace.c:mptcp_pm_nl_remove_doit():

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

	mptcp_userspace_pm_remove_addr_entry(msk, match);

After that, mptcp_pm_userspace_get_local_id() no longer finds the address,
and mptcp_userspace_pm_append_new_local_addr() adds it again as an implicit
entry, without checking that it is still announced.

The new subflow is then rejected on the 3rd ACK, but the entry stays in the
address list of the connection.

Before this patch, the lookup was done before the port check, so any such SYN
received after the removal added the entry again. The patch reduces this to a
small window.

> +		if (local_id < 0) {
> +			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINNOIDFOUND);
> +			subflow_add_reset_reason(skb, MPTCP_RST_EMPTCP);
> +			return -EPERM;
> +		}
> +		subflow_req->local_id = local_id;
> +		subflow_req->request_bkup = mptcp_pm_is_backup(subflow_req->msk,
> +							       (struct sock_common *)req);
> +
>  		subflow_req_create_thmac(subflow_req);

[Severity: Low]
This is a pre-existing issue, but the comment above
subflow_req_create_thmac() in net/mptcp/subflow.c doesn't match what the
function does:

/* validate received token and create truncated hmac and nonce for SYN-ACK */

The function only creates the nonce and the truncated HMAC. The token is
validated in subflow_token_join_request().

This comment is already corrected by the end of this series.

>  
>  		if (unlikely(req->syncookie)) {
> @@ -2226,9 +2229,7 @@ static void subflow_ulp_clone(const struct request_sock *req,
>  		WRITE_ONCE(new_ctx->remote_id, subflow_req->remote_id);
>  		new_ctx->token = subflow_req->token;
>  
> -		/* the subflow req id is valid, fetched via subflow_check_req()
> -		 * and subflow_token_join_request()
> -		 */
> +		/* the subflow req id is valid, set by subflow_check_req() */

[Severity: Low]
This is a pre-existing issue, as the previous comment had the same omission,
but should this comment in subflow_ulp_clone() also mention the SYN cookies
case?

For MP_JOINs with SYN cookies, the request being cloned is a new one that
never goes through subflow_check_req(). Its ID is restored by
net/mptcp/syncookies.c:mptcp_token_join_cookie_init_state():

	subflow_req->local_id = e->local_id;

This only concerns the comment, there is no effect at runtime.

>  		subflow_set_local_id(new_ctx, subflow_req->local_id);
>  	}
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
