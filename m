Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802248;
	b=RF9a7G2WdGoZ6K208dOXWErVlVmaNOxmgj26sHKS5D7fzytsYJgCBchUIdxM3RZpgHIZ
	 bFwqQn7atsv+VX/7t1LUnF5ZDq8i7DbK8CjpZrnTvnRFhazJPeOq/s3KRLbBll5DWlTT3
	 dD9zSubgbOAm6qirMmegN/p9JyAxJrpE7LFV6zm+GjO6S+3uu6dFwOorlLWDH7Qy/1FK3
	 52xTCdUFl1CWbQjQEbKfXKpV9YDfZp8p7+1MSNFBdJuY/imFDqM4A1x/LTMUd8ZAdiae8
	 On4YEpmDjytV03Uw/Ul49TrQJzyEZeVtC46WGgfk+y4NsAotJccHXWMTPM/8ZN0oGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802248;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Py2PXl58MrRW3TGgASMUItNjJ9JZVL0Wkz8PD7buXEo=;
	b=YFTjpCWk8yFBbmD+A+2VYN9oJ+6gbUeMthSw4UWH8Mw3vxCLUR6vmVIklQwnwMi035i8
	 Dnyrdx2dZoPEBGMD9Dtwu6vie6t2HsCThonCyZbncsjV7xxKspRY6WCMiaxxmqeL6tEmh
	 WBWaKO5hsgYNVI9SBLipVLp0M0WnRLcgHRI4m9xxs/Khkco9b8j3maEYboha+CuIFtFjk
	 5dGpdTdMMQINue04c0jB8kC5FTy41kHnws1nsj4MuYwhRizUS5OLn8harHxOy6oxVMI8Y
	 by+YtB5vGcX8amybrBc3PwQBGoUo/scnLOLeaOXTN+6P3fsrhzqJt1zdo7nFdf+18FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwUScztq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B78F6606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwUScztq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63DAD1F000D4;
	Fri,  1 Jan 2027 11:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802248;
	bh=Py2PXl58MrRW3TGgASMUItNjJ9JZVL0Wkz8PD7buXEo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iwUScztqaAJCSFz/MH+vUIyCHhSarcVSPEwsL+AJ50pIIOqjFlz8f5zdhfB6euA5s
	 vkXp+kxJ/wSQqm0HK2ndGavCnjX8HtqORrQX+L6Nu3Mc7mSNxZ1Ve18H8pg95iL9uR
	 UJTOsTr2n2Jz8uTHtaqi57bA4QDxTN01Jw9Xaw2OF6y1alJ/mNhUtt+xmplVp2PPge
	 A73n2vrGinVqtE05My/iGTZ+2IPzJDoRL7uy5a1wLLMz4o+xs2kDj+8xH8cjkeX0Zr
	 7bNTeY8eii90d7R3waNNBu+hCGCyD6KvRhWeb9DB3igyRZ2gWBMhzZSXkE5OG5KRpt
	 mAyEizJvb0wSQ==
Subject: Re: [PATCH mptcp-net v11 06/21] mptcp: pm: ignore closed subflows
 when removing addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:27 +0000
Message-ID: <179880224799.3131.1963606899473617637@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-6-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-6-22f201fcdea3@kernel.org>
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

Critical: 0 · High: 2 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The in-kernel ID 0 removal path can still queue a stale RM_ADDR
  when every subflow is closed, which is the bug this patch claims to…
- [High] The new check in mptcp_pm_has_subflow_saddr()
  (net/mptcp/pm.c:128) only skips subflows in TCP_CLOSE.
- [Medium] mptcp_pm_has_subflow_saddr() (net/mptcp/pm.c:128) reads the
  subflow state without holding the ssk lock, and its callers queue the…
- [Low] The commit message understates when the bug occurs.

--

mptcp: pm: ignore closed subflows when removing addr

This commit makes mptcp_pm_has_subflow_saddr() skip subflows in TCP_CLOSE, so
that removing an address that was not announced no longer queues an RM_ADDR
for a closed initial subflow. Such an RM_ADDR could stay pending and cause
the next subflow created by the peer to the same address to be closed.

> When removing an address that has not been announced, an RM_ADDR is only
> sent if a subflow is using this address. But the initial subflow stays
> in the list once closed, and it keeps its source address if its socket,
> or the listening one, is bound to it: an RM_ADDR was then queued for a
> closed subflow.

[Severity: Low]
This isn't a runtime bug, but is the bind condition described here complete?

It seems to apply only when the initial subflow goes through
tcp_disconnect(), for example after a reset, where inet_bhash2_reset_saddr()
keeps the address if SOCK_BINDADDR_LOCK is set.

On a graceful close, __mptcp_subflow_disconnect() in net/mptcp/protocol.c
takes the other branch:

	} else {
		tcp_shutdown(ssk, SEND_SHUTDOWN);
	}

Once the subflow reaches TCP_CLOSE, mptcp_close_ssk() returns early:

	if (subflow->close_event_done || READ_ONCE(subflow->local_id) < 0)
		return;

In that case tcp_disconnect() is not called, and the source address is kept
without any bind. The new check does cover this case.

Could the commit message mention that a bound socket is not always needed, so
that backporters don't rely on that condition?

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 98eeaa3c5e6a3..e67fe5d9b63ed 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -124,6 +124,10 @@ bool mptcp_pm_has_subflow_saddr(const struct mptcp_sock *msk,
>  	mptcp_for_each_subflow(msk, subflow) {
>  		skc = (struct sock_common *)mptcp_subflow_tcp_sock(subflow);
>  
> +		/* The initial subflow stays in the list once closed */
> +		if (inet_sk_state_load((struct sock *)skc) == TCP_CLOSE)
> +			continue;

[Severity: High]
Can the same stale RM_ADDR still be queued when the endpoint with ID 0 is
removed with the in-kernel PM?

mptcp_pm_nl_del_addr_doit() in net/mptcp/pm_kernel.c handles this ID
separately, and does not reach the helper modified here:

	if (addr.addr.id == 0)
		return mptcp_nl_remove_id_zero_address(sock_net(skb->sk), &addr.addr);

The only subflow-related check in mptcp_nl_remove_id_zero_address() is:

	if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
		goto next;

The list is not empty when the closed initial subflow is still in it, and the
address is then compared with the one from the msk, not from a live subflow.
After that, mptcp_pm_remove_addr() is called unconditionally.

If all the subflows are closed while the msk is still established:

  mptcp_nl_remove_id_zero_address()
    mptcp_pm_remove_addr()
      sets MPTCP_RM_ADDR_SIGNAL
      mptcp_pm_addr_send_ack_avoid_list()
        no active subflow: returns without sending

If the peer then creates a subflow to the initial address,
mptcp_pm_get_local_id() gives it ID 0 again. Would this new subflow then
carry the old RM_ADDR for ID 0, and be closed by the peer?

mptcp_userspace_pm_remove_id_zero_address() in net/mptcp/pm_userspace.c looks
similar at this commit, as it only checks that a subflow has local_id == 0.
That function is removed later in the series by "mptcp: pm: userspace: no ID0
exception for RM_ADDR", but the in-kernel path is unchanged at the end of the
series.

Should mptcp_nl_remove_id_zero_address() also check that the address was
announced or is used by a subflow that is not closed?

[Severity: High]
Is checking only TCP_CLOSE enough in mptcp_pm_has_subflow_saddr()?

When the initial subflow is closed gracefully, __mptcp_close_ssk() in
net/mptcp/protocol.c sets subflow->closing, but keeps the subflow in
conn_list. __mptcp_subflow_disconnect() then only calls tcp_shutdown(), so
the socket can be in LAST_ACK, FIN_WAIT1, FIN_WAIT2 or CLOSING.

For example, when the peer sends a FIN on the only remaining subflow:

  __mptcp_close_ssk()
    subflow->closing = 1
    __mptcp_subflow_disconnect()
      tcp_shutdown()                   CLOSE_WAIT -> LAST_ACK

  address removed before the final ACK is received
    mptcp_pm_has_subflow_saddr()       returns true
    mptcp_pm_remove_addr()             sets MPTCP_RM_ADDR_SIGNAL
      __mptcp_subflow_active()         false, nothing is sent

  final ACK received                   LAST_ACK -> TCP_CLOSE

If no other packet is sent on this subflow in the meantime, does the RM_ADDR
stay pending and close the next subflow created to the same address?

mptcp_subflow_is_closed() in net/mptcp/pm_kernel.c already covers both cases:

	return subflow->closing || inet_sk_state_load(ssk) == TCP_CLOSE;

Could the same condition be used here?

[Severity: Medium]
Can the subflow be closed between this check and the moment the RM_ADDR is
queued?

The state is read here without the ssk lock, and the callers,
mptcp_nl_remove_subflow_and_signal_addr() in net/mptcp/pm_kernel.c and
mptcp_userspace_pm_remove_addr_entry() in net/mptcp/pm_userspace.c, queue the
RM_ADDR in a separate step:

CPU0 (msk lock held)                   CPU1 (softirq)
mptcp_pm_has_subflow_saddr()
  the only subflow is ESTABLISHED
  returns true
                                       RST received on this subflow
                                         ssk moves to TCP_CLOSE
mptcp_pm_remove_addr()
  sets MPTCP_RM_ADDR_SIGNAL
  mptcp_pm_addr_send_ack_avoid_list()
    no active subflow: returns

A similar window seems to exist once a subflow has been selected, because
mptcp_pm_send_ack() drops pm.lock before taking the ssk lock.

In these cases nothing clears the signal, so it could be sent on the next
subflow, as described in the commit message. The window is short, and this
patch does handle the case where the subflow was already in TCP_CLOSE.

Would it make sense to drop the pending RM_ADDR when no usable subflow is
left to carry it?

> +
>  		mptcp_local_address(skc, &cur);
>  		if (mptcp_addresses_equal(&cur, saddr, saddr->port))
>  			return true;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
