Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158460;
	b=LYzdQ5tGqIk4lLR327MmaZ0LqT49LbvNadQCdFP38AAGSNTJadLjOxboVt1wPLqj61R4
	 C8jemEx3CF0pxa7ZD5yC3GXJJDwzNpsggRgzK/t16KbgdkMX3aV7hmxDpFI0sjVhajX29
	 1dh3CeIbVTph6uowsc64qBxt565Ps8fyi97S2R0JLBT88jVTLFn2Tvc2PirfNC8iQtlC+
	 0A+rU80VJ8IDTw9tlTMcQXo8i9QCTOsorOVjAP6R2MZtaqgARwMIhy6BxRmmcAheELNEj
	 N1XQrHzvlqH0cUidfNmVe3BnB1VGPAT3AoRWUH5r6ltC/FHDWPDv2CkijjftYG2qW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158460;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=v36T4yS7ZnGgfDnJDTSCDPs37wwCHFy25hCC5ysqiHk=;
	b=fm5jhvbspJ7oRk4FumQx+GUzyPsxo1oviTm+1GE0IGkvCryoJy3B++FWUcAdy5lBHJJD
	 rjNHX1pD002KslWAOPjFqLgG2D87XhGi1mc6V+hCP/WfudZa46GospjulM/6bofVNLnbM
	 TSbS5aCxJ9eTWwcEDORhefCyOS6sY/WrSaaacNRvVq67kWgMe+hxnqp5OLQxbELdQbgjP
	 O/KY02MOpugXSL4cNyCX+kp8cvRDj/sCzRJh3nPucnkE5no33OAOFXZSeE6sxVByqViOT
	 eKlN4JPIC0WQ27OW8wqcF6F3JzfGCfS2xcNhBjj+mmi8cERStFCqIiUFO/1+5tZ43bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Em/+kGbJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0F7606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 00:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Em/+kGbJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5851F000DD;
	Fri, 25 Dec 2026 00:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158460;
	bh=v36T4yS7ZnGgfDnJDTSCDPs37wwCHFy25hCC5ysqiHk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Em/+kGbJfhyWh+cmK4XIS4eDroq4caG27zHkUBLi9hI5YjQstfxSKU+wpTRxMHZTR
	 G2TmDZdcCqpHW4tysQuvIm5usLZwHTON+J+EqfURDLA8U5xn8JScJB9B/8eRFjh1fr
	 KjpvGdiQPO75cMpgZRawPLHYB2YGB6u3r/L2lcAkWduGfPAkxBNqwmiYOztpH2cXct
	 wZbLNc1geL6tfeFzc9wH96cSG+DAJjxwu5RvIiaBGwK26klvFAlCC6ezL5bJp9Joz+
	 OXE1Xg212vh2mh1leppcoXZ1qeBOc6OJHfTbsaF6ckZ848IUyF+4T30oZEhebxsrOe
	 L9Kn60tduRabw==
Subject: Re: [PATCH mptcp-next v7 4/9] mptcp: reject MP_JOIN earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 00:27:40 +0000
Message-ID: <179815846000.3131.10288116965876399312@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-4-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-4-b2675bf64324@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The early check added in subflow_token_join_request()
  (net/mptcp/subflow.c:137) misses joins that the in-kernel PM is…
- [Medium] With the userspace PM, the early check in
  subflow_token_join_request() (net/mptcp/subflow.c:137) can accept a…
- [Low] The new admission check in subflow_token_join_request()
  (net/mptcp/subflow.c:137) runs before the local ID lookup and before…
- [Low] The new description of MPTCP_MIB_MPJOINDISALLOWED in
  net/mptcp/mib.h:32 says 'RST JOIN early: not-fully-established msk or…
- [Low] At this commit, five subtests in
  tools/testing/selftests/net/mptcp/mptcp_join.sh still expect the old…

--

mptcp: reject MP_JOIN earlier

This commit moves the mptcp_can_accept_new_subflow() check to the reception
of the SYN + MP_JOIN, so that disallowed joins are refused before the SYN/ACK
instead of after the 3WHS. These early rejections, with or without SYN
cookies, are counted in a new MPJoinDisallowed MIB counter. MPJoinRejected is
now only used for joins rejected after the SYN/ACK.

> diff --git a/net/mptcp/mib.h b/net/mptcp/mib.h
> index 34a065b9e8dd7..625f65ba0b922 100644
> --- a/net/mptcp/mib.h
> +++ b/net/mptcp/mib.h
> @@ -27,8 +27,9 @@ enum linux_mptcp_mib_field {
>  	MPTCP_MIB_JOINACKMAC,		/* HMAC was wrong on ACK + MP_JOIN */
>  	MPTCP_MIB_MPJOINACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in ACK */
>  	MPTCP_MIB_MPJOINACKNOCTX,	/* MP_RST: no subflow context on ACK */
> -	MPTCP_MIB_JOINREJECTED,		/* The PM rejected the JOIN request */
> +	MPTCP_MIB_JOINREJECTED,		/* JOIN rejected after the SYN/ACK */
>  	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* MP_RST: JOIN on not-fully-established msk */
> +	MPTCP_MIB_MPJOINDISALLOWED,	/* RST JOIN early: not-fully-established msk or PM */

[Severity: Low]
This isn't a functional bug, but is the "RST JOIN early" description of
MPTCP_MIB_MPJOINDISALLOWED in net/mptcp/mib.h accurate with SYN cookies?

subflow_token_join_request() increments the counter whatever the value of
req->syncookie, but subflow_v4_route_req() in net/mptcp/subflow.c only sends
a reset without SYN cookies:

	dst_release(dst);
	if (!req->syncookie)
		tcp_request_sock_ops.send_reset(sk, skb,
						mptcp_get_rst_reason(skb));
	return NULL;

subflow_v6_route_req() has the same condition. When SYN cookies are in use,
the SYN + MP_JOIN is then silently dropped, while the commit message says the
counter also covers that case.

Would something like "JOIN rejected at SYN time: ..." be more accurate?

[ ... ]

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 08b428f9c9021..522f7e4a72c0f 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -126,12 +127,24 @@ static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
>  	msk = mptcp_token_get_sock(sock_net(req_to_sk(req)), subflow_req->token);
>  	if (!msk) {
>  		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINNOTOKEN);
> +		*reason = MPTCP_RST_EMPTCP;
> +		return NULL;
> +	}
> +
> +	/* Racy check: done again when creating the subflow, then the PM and
> +	 * the fallback are checked at finish_join time.
> +	 */
> +	if (!mptcp_can_accept_new_subflow(msk)) {

[Severity: Medium]
Can this early check in subflow_token_join_request() (net/mptcp/subflow.c)
miss joins that the in-kernel PM is already certain to refuse?

mptcp_can_accept_new_subflow() only reads the cached pm->accept_subflow flag,
and does not compare pm->extra_subflows with the limit. The flag seems to
stay true in at least two cases where the limit is already reached:

- The slots are used by locally initiated subflows: fill_remote_addr() and
  the other fill_*() helpers in net/mptcp/pm_kernel.c increment
  extra_subflows without clearing accept_subflow.

- mptcp_pm_nl_set_limits_doit() lowers the limit to or below the current
  extra_subflows of an existing connection. It only writes the per-netns
  values.

In these states, the SYN + MP_JOIN passes the check, the SYN/ACK is sent and
the 3WHS completes. mptcp_finish_join() in net/mptcp/protocol.c then rejects
the join and counts it in MPJoinRejected, because of this code in
net/mptcp/pm.c:

mptcp_pm_allow_new_subflow() {
	...
	if (READ_ONCE(pm->accept_subflow)) {
		ret = pm->extra_subflows < limit_extra_subflows;
		if (ret && ++pm->extra_subflows == limit_extra_subflows)
			WRITE_ONCE(pm->accept_subflow, false);
	}
	...
}

The flag is not cleared when ret is false, so each later join would go
through the same sequence, without any race being needed.

The join is still correctly refused, as before this patch, but this looks
like the situation the commit message says is avoided:

    This avoids situations where the 3WHS is done, then the joined subflow
    is rejected.

Could the early check also compare extra_subflows with the current limit for
the in-kernel PM?

[Severity: Medium]
With the userspace PM, could the same check in subflow_token_join_request()
(net/mptcp/subflow.c) let a join through when no userspace daemon is
listening?

mptcp_can_accept_new_subflow() falls back to accept_subflow without looking
at the PM type:

	return mptcp_is_fully_established((void *)msk) &&
		((mptcp_pm_is_userspace(msk) &&
		  mptcp_userspace_pm_active(msk)) ||
		 READ_ONCE(msk->pm.accept_subflow));

That flag starts as false with the userspace PM, but it looks like it can
become true after a failed subflow creation:

mptcp_pm_nl_subflow_create_doit()
  msk->pm.extra_subflows++
  __mptcp_subflow_connect()
    kernel_bind() fails
    mptcp_pm_close_subflow()
      __mptcp_pm_close_subflow()
        WRITE_ONCE(msk->pm.accept_subflow, true)

The last step happens when the decremented extra_subflows is below the
in-kernel PM limit, which is 2 by default.

If the daemon then stops, a SYN + MP_JOIN to the initial local address would
pass the early check and get a SYN/ACK. The join would only be rejected in
mptcp_finish_join(), because the userspace branch of
mptcp_pm_allow_new_subflow() requires an active daemon.

The flag handling predates this patch and the join is still refused in the
end, but should accept_subflow be ignored here for userspace-managed
connections?

> +		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINDISALLOWED);

[Severity: Low]
This isn't a functional bug, but should the commit message mention that two
other existing counters are affected by the new order?

subflow_token_join_request() now returns NULL here before subflow_check_req()
in net/mptcp/subflow.c reaches the port checks:

	if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
		...
		if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
			...
		}
		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINPORTSYNRX);
	}

When a SYN + MP_JOIN arrives on a different port while
mptcp_can_accept_new_subflow() is false, it is no longer counted in
MPJoinPortSynRx (announced port) or MismatchPortSynRx (unannounced port).
Only MPJoinDisallowed is incremented.

The commit message only describes the move from MPJoinRejected to
MPJoinDisallowed, and mib.h still documents the two port counters as
"Received a SYN MP_JOIN with a different port-number" and "Received a SYN
MP_JOIN with a mismatched port-number".

[Severity: Low]
Are these subtests in tools/testing/selftests/net/mptcp/mptcp_join.sh
expected to fail when running the script at this exact commit, e.g. during a
bisection?

- single subflow, limited by server
- multiple subflows, limited by server
- subflows limited by server w cookies
- userspace pm type rejects join
- userspace pm type prevents mp_prio

They set join_syn_rej=1, which is checked against MPJoinRejected, and all but
the SYN cookies one also expect a SYN/ACK for the rejected join. These joins
are now refused at SYN time and counted in MPJoinDisallowed, which
chk_join_nr() does not read yet.

The commit message already notes that the selftests need to be adapted, and
this is resolved by the next patch in the series, "selftests: mptcp: join:
adapt to MPJ rejected earlier", so nothing more seems to be needed at the end
of the series.

> +		*reason = MPTCP_RST_EPROHIBIT;
> +		sock_put((struct sock *)msk);
>  		return NULL;
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324%40kernel.org
