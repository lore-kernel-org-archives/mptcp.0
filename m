Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802250;
	b=ByBhR/MeWXRSNTupUqycZjokX/kJH1SLKgugAOmBWax9TsHGjCFFA36fM+c4INjAFVGs
	 kPu++U24OrZ59CMQpRx0HhBskYvxIP2d432FrzYAWltQyxcMmTYA4NjIJtRjOPCWXGbXQ
	 iQgj4MdEymS7pd5umZ9rCdmx/mno7DtoRTRdKp8UU3lcIX+rE0hdrZc8Uwwwzmn1+1olS
	 ExOI4ilQpZbnxsszejeBJG3PAMSNzJBwNpAgjrHMlLLXLxS7yNqqlI3Hi9ifcs1UdJucS
	 ER2l1cc7zcal03IWlHY1gPafd7JgVZhuUbVC0EFQguei2VZCVGpuZDz8xLVOtliq2/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802250;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WYIbBdmxMpXxpoOSqBaSkGhggYjzLUqDuefNuldXU9I=;
	b=D6TmIoOhrBt6LgU6J6xnUOCDZiv7BfxhwWensexxSOpW4y1S+WjcEpAZA3ZCAbgfL7bP
	 bwCs4VhNaT1sk7HhTt9RSDGLW845Fy1/QQh61EXAV1ck4Ee2biBm4FfZmPGgwBRRxx8XT
	 A2q8X/4W0Bt1Hg2Sxt2xLqmGJ7ny6+5uXHh/qb+IxJ0CQgLcUve6+wYFaTCDJJfmmOi4s
	 L8bEhxU9HWd9lHFYeru908COC/tjtBbRjufSdDVk4GDnmOM1SM4/bN1gzPowFx0/A5ui+
	 jmQGVMZc7tK6eFSojHsR4bV0xGC0IOZ7475jLw0eIAdCABMflB8luL0Ii9JF85+1UeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPjvlyg0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6FA606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPjvlyg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0591C1F000D3;
	Fri,  1 Jan 2027 11:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802250;
	bh=WYIbBdmxMpXxpoOSqBaSkGhggYjzLUqDuefNuldXU9I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BPjvlyg0HMMty4ttU+ikQrabRBvKWb6mAxvHBJWso0iaUrqWX7d7MI0CcpKkzDiY0
	 2CH3eVrAPw1iKzVTUq/GlsfTKvEBnvHuyaf9oYhBwlfkomfRMCCegkVwu2ag3SlBUR
	 kLtckbE7ZK8Lm1BcUAO4+lEwTePsDRigh8Szu9pg7EgGHpaEu9JIbf1o/3PgY+Sbfd
	 Ekrc2f3yzFLRPU3+YRrPwAAJMAq01R8sIIagYwRvunqooOvNLLdhSADG1iv3ipt3Qg
	 hOE1zdQRbqVZsr0PWF+GcNjlyxC9Ee/3BoJh9QIq4/R3St9qj3VdI/dA953yeRN6pY
	 DZzzP252xhyeA==
Subject: Re: [PATCH mptcp-next mptcp-net v11 09/21] mptcp: pm: kernel: use
 announced ID for initial addr:port
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:29 +0000
Message-ID: <179880224959.3131.11776391598288033364@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-9-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-9-22f201fcdea3@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The announced ID is read when the MP_JOIN SYN is received and
  stored in subflow_req->local_id (net/mptcp/subflow.c:278-286).
- [Low] At this commit, the comment added in subflow_check_req()
  (net/mptcp/subflow.c:284), "The userspace PM has already given the…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but at this
  commit subflow_check_req() and subflow_syn_recv_sock()…
- [Medium] This problem wasn't introduced by this patch, but the
  announcement check on the 3rd ACK in subflow_syn_recv_sock()…

--

mptcp: pm: kernel: use announced ID for initial addr:port

When the initial address is also announced with another port, an MP_JOIN to
that port was answered with ID 0 instead of the announced ID, so a later
RM_ADDR did not close the subflow. This patch makes the check on the announced
port return the announced ID, and uses it in the reply with the in-kernel PM.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index b285bf8a7d3c8..aecc758a3373d 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -270,14 +270,20 @@ static int subflow_check_req(struct request_sock *req,
>  		}
>  
>  		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
> +			int local_id;
> +
>  			pr_debug("syn inet_sport=%d %d\n",
>  				 ntohs(inet_sk(sk_listener)->inet_sport),
>  				 ntohs(inet_sk((struct sock *)subflow_req->msk)->inet_sport));
> -			if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
> +			local_id = mptcp_pm_announced_get_id(subflow_req->msk, sk_listener);
> +			if (local_id < 0) {

[Severity: Medium]
This is a pre-existing issue, but can valid MP_JOINs be reset here when the
listener is bound to a wildcard address?

With the userspace PM, A:P2 can be announced while the application listens on
0.0.0.0:P2 or [::]:P2. The lookup key is taken from the listening socket:

net/mptcp/pm.c:mptcp_pm_announced_get_id() {
    ...
	mptcp_local_address((struct sock_common *)ssk, &saddr);
    ...
	entry = mptcp_pm_announced_lookup(msk, &saddr);
    ...
}

mptcp_pm_announced_lookup() needs an exact address and port match, so the
wildcard address never matches A:P2. The helper then returns -1, and the
MP_JOIN is reset with MPTCP_MIB_MISMATCHPORTSYNRX incremented.

The 3rd ACK check in subflow_syn_recv_sock() also passes the listener, and
has the same mismatch.

This appears to be fixed by the next patch in the series, "mptcp: check the
port the MP_JOIN was sent to", which passes the request and child sockets
instead.

>  				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
>  				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
>  				return -EPERM;
>  			}
> +			/* The userspace PM has already given the right ID */
> +			if (!mptcp_pm_is_userspace(subflow_req->msk))
> +				subflow_req->local_id = local_id;

[Severity: Low]
Is this comment always accurate at this point in the series?

With the userspace PM, MPTCP_PM_CMD_SUBFLOW_DESTROY removes the exact
addr:port entry from userspace_pm_local_addr_list, but leaves the anno_list
entry in place:

mptcp_pm_nl_subflow_destroy_doit()
   mptcp_userspace_pm_delete_local_addr()
      list_del_rcu(&entry->list);

If the peer then sends a new MP_JOIN to the initial address and this announced
port, mptcp_userspace_pm_lookup_addr() no longer finds an exact port match,
and falls back to the ID0 entry, which has no port:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_lookup_addr() {
    ...
			if (!wildcard && (!addr->port || !entry->addr.port))
				wildcard = entry;
    ...
	return wildcard;
}

The port check above still passes, but the announced ID is discarded for the
userspace PM. Would the SYN-ACK then carry ID 0 instead of the announced ID?

This no longer applies at the end of the series: "mptcp: pm: userspace: keep
addr on subflow destroy" removes this deletion.

>  			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINPORTSYNRX);
>  		}
>  
> @@ -1020,7 +1026,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
>  				pr_debug("ack inet_sport=%d %d\n",
>  					 ntohs(inet_sk(sk)->inet_sport),
>  					 ntohs(inet_sk((struct sock *)owner)->inet_sport));
> -				if (!mptcp_pm_announced_has_ssk(owner, sk)) {
> +				if (mptcp_pm_announced_get_id(owner, sk) < 0) {

[Severity: Medium]
Should the returned ID be compared with subflow_req->local_id here, for the
in-kernel PM?

The ID is saved in subflow_check_req() when the SYN is received, but only the
sign of the returned value is checked on the 3rd ACK. If the signal endpoint
is replaced in between, the subflow seems to be accepted with the old ID:

  SYN: subflow_req->local_id = X, the SYN-ACK carries X
  endpoint X is removed, no subflow found in conn_list
  same address and port added back with ID Y, and announced
  3rd ACK: mptcp_pm_announced_get_id() returns Y, the join is accepted
  the child keeps local_id X

When endpoint Y is removed later, mptcp_pm_rm_addr_or_subflow() skips this
subflow, because its local ID is X:

	if (rm_type == MPTCP_MIB_RMSUBFLOW && id != rm_id)

The v11 notes mention this case, and rely on the peer closing the subflow with
the RM_ADDR for X. Is that enough if this RM_ADDR is lost, or dropped by
mptcp_pm_remove_addr() because another one is still pending?

net/mptcp/pm.c:mptcp_pm_remove_addr() {
    ...
	if (mptcp_pm_should_rm_signal(msk)) {
		MPTCP_ADD_STATS(sock_net((struct sock *)msk),
				MPTCP_MIB_RMADDRTXDROP, rm_list->nr);
		return -EINVAL;
	}
    ...
}

In that case, the subflow would stay open on both sides with an ID that no
longer matches any endpoint. Rejecting the join when the two IDs differ would
avoid this. This code is unchanged at the end of the series.

[Severity: Medium]
This isn't a bug introduced by this patch, but can an endpoint removal race
with this check and the call to mptcp_finish_join() just after it?

pm.lock is released when mptcp_pm_announced_get_id() returns, before the
subflow is visible to the removal path:

CPU1
mptcp_nl_remove_subflow_and_signal_addr()
   lock_sock(sk);
   remove_subflow = mptcp_pm_has_subflow_saddr(msk, addr);  // false

CPU0
subflow_syn_recv_sock()
   mptcp_pm_announced_get_id()  // valid ID

CPU1
   mptcp_pm_remove_announced()
   // mptcp_pm_rm_subflow() is skipped

CPU0
   mptcp_finish_join()
      list_add_tail(&subflow->node, &msk->join_list);

CPU1
   release_sock(sk);
      __mptcp_flush_join_list()
         list_move_tail(&subflow->node, &msk->conn_list);

The announcement is not checked again when the subflow is moved to conn_list,
and the local removal path never saw this subflow.

Does the subflow then stay open after the endpoint removal, if the RM_ADDR is
lost or dropped by mptcp_pm_remove_addr()?

>  					SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTACKRX);
>  					subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
>  					goto dispose_child;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
