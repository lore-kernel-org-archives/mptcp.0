Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634734;
	b=AxDLJRjgwSM9Y7rG25T351JhctC0TFyJ877NTit/FpK/iaRjAsNQLBpcLd7r59ZnWi2D
	 LYWBm9e3VoZQf4xoUk4RIzwWj8YU4oORD5K27+Vgp4bNbn2JcFTR3KST7AA/0t6yX0vEr
	 +i9VgdLVqck4QFFaLV3u+Clj1DqdimAAQQCL5Q6GUK85VqEgCegKRwdD32g8lzNurD9iz
	 +EK0byabMx/9F7+9nWs1Uw1zMLIEJE7qu3xUsDAeAjMiHV2xmCjmpY5DeWAr2qF0nQzbZ
	 g55NAeGchtbBIhgECxZUgT/bVaZfVc6PcFJAxNS7N++tW2fitb4yU4BttcRUvfam5xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634734;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DBvXBQumpg5S1wGWRgJjGyFn4B07QKq/0V+/8cgihlM=;
	b=BrbBo9pTH9V995JoBwu8M/SsT4nGIfLAL11Vdj2aoxgLRrmQcnrStHJ6LLCPCUDAyHSx
	 oAUAHOc8U+94w3vFSsZaDOtMNzirKObN0ThvK9h4Ngj5uxB4aC+UA+P+p7TFxK8oWtBjJ
	 KmMe97RU6E3mOF0zIOO69ppBrKsRxHEDBGQYhNHhCIxh0Ps4ZQln6YnMCL6O5ukcelhLE
	 Hy5RY4lq99/np29LYRujaR898LQapFdoaEf8HhZMxClAS8PqMp4eAXSiE6mx3BJzQGLh6
	 SSUuvsL0ohZNvRXzQRj1SAV6OsyVdCFn4QO+YcqwWT0ZumQMKwb1fz/sgVmcuFg5AUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPIwWPer;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E61E606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 12:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPIwWPer
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA7651F000DA;
	Wed, 30 Dec 2026 12:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634734;
	bh=DBvXBQumpg5S1wGWRgJjGyFn4B07QKq/0V+/8cgihlM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RPIwWPerDRgX/UnDTbflAlUivkcAyrDZY84Aw/HFV4r4kDygJseYHsl5sLyag57K4
	 zMLbIXrGe3Mx2l3JaxyqDizHbZUYaezj8qSK2qPhmfTMaf9d4qlPHgnMzfaljRpclR
	 gSAx9ibvEkZYrJuGir9cT5dgo3C2NfKJNKRziSlhrvpd/qSe7SMqM3u9XwaPU1LB1M
	 whX+yf2zD3Qy/5IAmbf1LbOzczrSPwSbeIa+yGOQKjUDs066ddhUX1BbOOKiZGjvgi
	 k4t4TmRH+B/IvILHosFn2q8tTVO1324QNNL/DTTjog9u6tdq7NHQxla4pELcmZAlAU
	 uPz3vfiRh+PRQ==
Subject:
 Re: [PATCH mptcp-net v4 19/19] mptcp: pm: kernel: laminar: set ID 0 if needed
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 12:45:33 +0000
Message-ID: <179863473346.3131.5566613666345803970@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-19-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-19-de3bfa0879d9@kernel.org>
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

Critical: 0 · High: 1 · Medium: 0 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The ID 0 remapping added in fill_local_laminar_endp()
  (net/mptcp/pm_kernel.c:579) only works when msk->mpc_endpoint_id…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  fill_local_laminar_endp() (net/mptcp/pm_kernel.c:581) increments…
- [Medium] This problem wasn't introduced by this patch, but the endpoint
  loop in fill_local_laminar_endp() (net/mptcp/pm_kernel.c:556-584) does…

--

mptcp: pm: kernel: laminar: set ID 0 if needed

This commit makes fill_local_laminar_endp() use the ID 0 when the selected
laminar endpoint is the one linked to the initial subflow. Without it, the
address of the initial subflow could be reused with the ID of the endpoint,
and the resulting subflow was not closed when the endpoint was removed.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 4b450f543bde8..15c15718e9821 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -575,6 +575,9 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
>  		    local->addr.id != msk->mpc_endpoint_id)
>  			msk->pm.local_addr_used++;
>  
> +		/* Special case for ID0: set the correct ID */
> +		local->addr.id = mptcp_endp_get_local_id(msk, &local->addr);
> +

[Severity: High]
Can fill_local_laminar_endp() in net/mptcp/pm_kernel.c still pick the
endpoint ID here when msk->mpc_endpoint_id has not been set yet?

The helper only returns 0 if mpc_endpoint_id already matches the endpoint:

	return msk->mpc_endpoint_id == addr->id ? 0 : addr->id;

There seem to be two ways to get here with mpc_endpoint_id still at 0.

The first one is when the initial subflow is closed before the first call to
mptcp_mpc_endpoint_setup(). With only laminar endpoints,
mptcp_pm_kernel_init() leaves work_pending false, so the setup first runs
when an ADD_ADDR is received.

If a peer-initiated MP_JOIN keeps the connection alive in the meantime,
msk->first is kept, but it has been disconnected:

__mptcp_close_ssk()
  __mptcp_subflow_disconnect()
    tcp_disconnect()
      inet_bhash2_reset_saddr()

This clears the source address, unless the socket was explicitly bound to
one. mptcp_mpc_endpoint_setup() then reads the address from msk->first:

	mptcp_local_address((struct sock_common *)msk->first, &mpc_addr);

No endpoint is found, but MPTCP_PM_MPC_ENDPOINT_ACCOUNTED is still set, so
the lookup is not retried. Would the peer then see the same address with the
ID 0 and with the ID of the endpoint?

The second one is when the endpoint is added, or re-added, while
MPTCP_PM_MPC_ENDPOINT_ACCOUNTED is already set. The endpoint is visible in
endp_list before mptcp_nl_add_subflow_or_signal_addr() reaches this msk:

	if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
		msk->mpc_endpoint_id = addr->id;

If an ADD_ADDR is handled in that window, can a subflow be created with the
endpoint ID, even if the initial subflow is still alive? The unavail_id check
would look at the bit of the endpoint ID instead of bit 0.

Once mpc_endpoint_id is set, removing the endpoint asks for the ID 0 in
mptcp_nl_remove_subflow_and_signal_addr():

	list.ids[0] = mptcp_endp_get_local_id(msk, addr);

mptcp_pm_rm_addr_or_subflow() skips subflows with a different local ID, so
does the new subflow stay established after the removal?

For an endpoint with both the subflow and laminar flags, local_addr_used
would also have been incremented just above the new code. On removal,
__mark_subflow_endp_available() is called with the ID 0 and does not
decrement it. Does the counter then stay one too high?

The notes below the --- line mention that mpc_endpoint_id might not be set,
and defer this to "mptcp: pm: kernel: always use ID 0 for MPC endp" in
mptcp-next. They do not mention the local_addr_used imbalance, and the commit
message itself does not mention this limit.

Could that follow-up be sent with this fix or to the same trees, or could the
limit at least be described in the commit message?

>  		msk->pm.extra_subflows++;

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can
extra_subflows go over limit_extra_subflows here?

fill_local_laminar_endp() in net/mptcp/pm_kernel.c increments the counter
without checking the limit. An incoming MP_JOIN can take the last slot in
mptcp_pm_allow_new_subflow(), which only clears accept_subflow:

	if (ret && ++pm->extra_subflows == limit_extra_subflows)
		WRITE_ONCE(pm->accept_subflow, false);

accept_addr stays set, so mptcp_pm_add_addr_received() still accepts a
following ADD_ADDR with a new address and a non-zero ID.

mptcp_pm_nl_add_addr_received() only compares extra_subflows with the limit
after having called __mptcp_subflow_connect(). With a limit of 1, would this
sequence give two extra subflows?

The notes below the --- line acknowledge this, and defer it to "mptcp: pm:
kernel: respect subflows limit".

>  		found = 1;
>  		break;

[Severity: Medium]
This is also a pre-existing issue, not introduced by this patch, but can this
loop in fill_local_laminar_endp() in net/mptcp/pm_kernel.c stop on an
endpoint that cannot be used?

An endpoint with the signal and laminar flags can have a port, and the loop
does not check entry->addr.port. mptcp_pm_nl_append_new_local_addr() adds
endpoints with a port at the head of endp_list, so they are considered before
the ones without a port.

When such an endpoint is selected, __mptcp_subflow_connect() tries to bind to
the address and port already used by the endpoint's own listening socket:

	err = kernel_bind(sf, (struct sockaddr_unsized *)&addr, addrlen);

This bind fails, and mptcp_pm_nl_add_addr_received() does not resume the
selection. Does this mean that no subflow is created for this ADD_ADDR, even
if another laminar endpoint could have been used?

The notes below the --- line acknowledge this, and defer it to "mptcp: pm:
kernel: laminar: skip endp with a port" in mptcp-next.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9%40kernel.org
