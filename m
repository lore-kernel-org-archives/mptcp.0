Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798682730;
	b=TdKWw5ZSNnYTDyctY4bX7NRpNz7oc9d8mCBM7G6RdlGW9rKTLFPlFF2MsGSzk2wlxxrU
	 i/KD2TaThUwbGAy/wSiJgEYfVzWm6L2+w5sFfBnpr5sNEkP4zZmPog4d+wSS4mYbAF8lv
	 bdN1hjVRkzSf6Ji06zZYenhXj323cPaeKan5LjL3mzSBmaGwpJq4jQvX/Bq8AgJAQkq/B
	 /xgX8FQp2d7hgBFOeHAO8+oZiKmnmtiYCe9NzNSRFa//oRW6Jqn9gvjPJrCDtWdqCOWNc
	 lx8djsWBEcFxMZx7WFB++S2RBviZ+9to5bjguyXXZVdbH/SYQ2WE+u/LMY5SJjN+2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798682730;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u0BEgul8g1Eu+z7L2+0eUYkJMWUbaY6bcqLD3ztevrg=;
	b=2FaILbUPXpOOeVpGFDaS0//CZoOajWoCopvyILDGMlchQshpedNwgL2ASsU/28RqD9e0
	 1zKyYitmiN7u+M5q1l/PlV9iBHD6b5U/AAaQjGx/+l74HJdtPWJ/8tTbRLeCK6hu+ca1+
	 /6rI3+9r/Aa4jXcecvnwW07eqjcSrqJMa+m+rQITJL/z5gkKcj9JcCzDoXEts7TEb3T66
	 mX51EcHHtoXDt0cpQfTOCJmvu6Q/hF/puGuq/1Q91iqc+8nxJ3qpLGSXRL3du/9IxZbJF
	 ELOpdIiZNuInm5BXVhd/uK9VpSSb8PefpD7OYhluZOtZAmdzUSq7hp+K4JaN87ng7Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCo8HYz4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1888E606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 02:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCo8HYz4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC101F008B3;
	Thu, 31 Dec 2026 02:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798682729;
	bh=u0BEgul8g1Eu+z7L2+0eUYkJMWUbaY6bcqLD3ztevrg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VCo8HYz4AQhbtaD41g5AJ0Gv6YKmkN1pjkbayORr6yZ4SuWXfaunQtmFg2HuITXs2
	 j07vkIEG3Pg64r3ZGZ6X6vFGg0sIHQgSSkQt5C8XxUd3aa7YNrikh5SSN1nbTi7v5P
	 4ef8oAZWEldi8DGSgmvHJ0Edln2IcixLOOujwOIKZHHozfU0X9hSV9OXFZWgSZW0Us
	 E/02KLF/gTFf9fJsEbFUNU8IC0T2qe23iW/LS5LxJsOUtFDcf+ao93Tu3B5z2Lm+EY
	 gnD4gVCDVxXaPR1aI/05KqFEllBvv1IqA6bupYPyDE9cZHpsuprJGl8XD+6MzcHe3H
	 A5etfqt97abPA==
Subject:
 Re: [PATCH mptcp-next v8 9/9] mptcp: pm: kernel: no cmd after a disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 31 Dec 2026 02:05:28 +0000
Message-ID: <179868272896.3131.13714093802739131877@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-9-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-9-97918e12732b@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] msk->mpc_endpoint_id is not reset on disconnect, and the new
  early exit in mptcp_nl_remove_subflow_and_signal_addr()…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the
  userspace PM netlink handlers in net/mptcp/pm_userspace.c have the…

--

mptcp: pm: kernel: no cmd after a disconnect

This commit adds a helper, mptcp_pm_nl_lock_sock(), which takes the msk
socket lock and then checks that the connection is still fully established
and still has the same token. All the in-kernel PM loops over the token list
now use it, so that an endpoint change is not applied to the next connection
when a socket is disconnected and reused.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 2cb3eb16c6222..54d05470e018a 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1002,6 +1002,23 @@ static bool mptcp_pm_kernel_get_priority(struct mptcp_sock *msk,
>  	return backup;
>  }
>  
> +/* Only if not disconnected in the meantime: not for the next connection */
> +static bool mptcp_pm_nl_lock_sock(struct mptcp_sock *msk)
> +{
> +	struct sock *sk = (struct sock *)msk;
> +	u32 token = READ_ONCE(msk->token);
> +
> +	if (!READ_ONCE(msk->fully_established) || !mptcp_pm_is_kernel(msk))
> +		return false;
> +
> +	lock_sock(sk);
> +	if (token && token == msk->token && READ_ONCE(msk->fully_established))
> +		return true;

[Severity: Medium]
This isn't a bug introduced by this patch, but do the userspace PM handlers
in net/mptcp/pm_userspace.c have the same disconnect and reuse race?

mptcp_userspace_pm_get_sock() resolves the token and checks the PM type
without the msk socket lock, and returns with only a reference held:

	msk = mptcp_token_get_sock(genl_info_net(info), nla_get_u32(token));

These callers then take lock_sock() and do not look at msk->token again:

  mptcp_pm_nl_announce_doit()
  mptcp_userspace_pm_remove_id_zero_address()
  mptcp_pm_nl_remove_doit()
  mptcp_pm_nl_subflow_create_doit()
  mptcp_pm_nl_subflow_destroy_doit()
  mptcp_userspace_pm_set_flags()

If the application calls connect(AF_UNSPEC) and then connect() on the same
socket in that window, can the command be applied to the next connection?

For example, mptcp_userspace_pm_remove_id_zero_address() only requires a
subflow with local_id 0 once the lock is held. The initial subflow of the
next connection normally satisfies that, so an RM_ADDR for ID 0 could be sent
on a connection it was not meant for.

In mptcp_pm_nl_subflow_create_doit(), a disconnect alone seems to be enough
to cause a problem, because the counter is incremented before lock_sock():

	spin_lock_bh(&msk->pm.lock);
	msk->pm.extra_subflows++;
	spin_unlock_bh(&msk->pm.lock);

	lock_sock(sk);
	err = __mptcp_subflow_connect(sk, &local, &addr_r);

If mptcp_disconnect()->mptcp_pm_data_reset() zeroes extra_subflows between
the two, can the -ENOTCONN error path of __mptcp_subflow_connect() reach this
warning in __mptcp_pm_close_subflow()?

	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&

Would a similar token check under the lock be useful there, with the
extra_subflows increment moved after it?

> +
> +	release_sock(sk);
> +	return false;
> +}
> +

[ ... ]

> @@ -1139,11 +1154,9 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
>  		struct sock *sk = (struct sock *)msk;
>  		bool remove_subflow;
>  
> -		if (!READ_ONCE(msk->fully_established) ||
> -		    mptcp_pm_is_userspace(msk))
> +		if (!mptcp_pm_nl_lock_sock(msk))
>  			goto next;

[Severity: Medium]
Can this early exit leave a stale msk->mpc_endpoint_id for the next
connection?

When the removal of an endpoint races with a disconnect, the goto next in
mptcp_nl_remove_subflow_and_signal_addr() now also skips this code, which was
previously still executed on the disconnected socket:

	if (msk->mpc_endpoint_id == entry->addr.id)
		msk->mpc_endpoint_id = 0;

The reset done in mptcp_pm_flush_addrs_and_subflows() is skipped in the same
way when mptcp_nl_flush_addrs_list() races with a disconnect.

The disconnect itself does not clear the field. mptcp_pm_data_reset() only
covers the pm data, and mpc_endpoint_id is a separate field of struct
mptcp_sock:

	memset(&pm->reset, 0, sizeof(pm->reset));
	pm->rm_list_tx.nr = 0;
	pm->rm_list_rx.nr = 0;

Could the following sequence then happen?

  - Connection A has mpc_endpoint_id = 7.

  - Endpoint 7 is removed while the application disconnects:
    mptcp_pm_nl_lock_sock() returns false, and the value 7 is kept.

  - The socket reconnects from an address without an endpoint:
    mptcp_mpc_endpoint_setup() finds no entry, and leaves the 7 in place.

  - A new endpoint is added with ID 7 and an unrelated address: the address
    comparison in mptcp_nl_add_subflow_or_signal_addr() fails, so the stale
    value stays.

>From there, mptcp_endp_get_local_id() translates this endpoint to ID 0:

	return msk->mpc_endpoint_id == addr->id ? 0 : addr->id;

Changing the fullmesh flag of this endpoint calls mptcp_pm_nl_fullmesh()->
mptcp_pm_rm_subflow() with ID 0. Does that close the initial subflow of the
new connection? Removing the endpoint once it has been used for a subflow
looks like it has the same result.

This is close to a case listed in the commit message:

  - Endpoint added: it could be linked to the initial subflow of the next
    connection, even if this one uses another address. This subflow was
    then closed when removing this endpoint.

Would it make sense to reset mpc_endpoint_id on disconnect, for example in
mptcp_pm_data_reset()?

>  
> -		lock_sock(sk);
>  		remove_subflow = mptcp_pm_has_subflow_saddr(msk, addr);
>  		mptcp_pm_remove_announced(msk, addr, remove_subflow &&
>  					  !(entry->flags & MPTCP_PM_ADDR_FLAG_IMPLICIT));

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-reset-mpj-early-v8-0-97918e12732b%40kernel.org
