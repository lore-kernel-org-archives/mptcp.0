Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355468;
	b=YHVkWinYkbB+WdNf9KEFBMgQR5rMGQWeb+i7B61vBaO6z3aLimh537lTpAoRdGNxUwAE
	 tFlcNrKquNf7kZK0uamRp3YCIqv9NFm16SuUUiKsbJtIOuG8RNJw554a9lUlui6sptiee
	 3GGFJhq0CDNPqcN85mHvFKd0vA3/clbte4aSzgvCnZ9IxAhGF9XgLn0rWZEVADGwnf5Wn
	 IYBFfmMUtqJxHcr0bGZBvQBkT/PsCxLT/fz84rtM6CC89yAHa/Y/MatTLWaJbPHMbR0vp
	 pcWb94OLFdKZej1eAUfXEpWdkZP0CN1hNw9ZSyxN8l8R23iCIvDKpxcDyNO/bzxwjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355468;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MiUBUcnKQbpIFbx0PNGvnx9U711xwKBq2xvbmusUfrQ=;
	b=ILG/6mF/Jxqos4vrYCDdGL8C0Mm8bhjRSXnNxzLA8YfCGmbUyd4Kln4Dc0tvpJHPzRS+
	 9c3G6BwukAxLEgkxF4EnXVQ0SD7mVpNiReXAE4rhkaOFPj3DPl/N/U6VBs6lXb8Kh85wj
	 rRDS+3tYNjhzGZKLAtRDodGEKvS/dsdwXQ15oZl76rlZBx1TrYUCwzfJvpk7LIVgyY5Yd
	 3cvF3B5d7elRxi9+knnHBKBA6T70l0HR6mDdB3kvJVnQwdHFkLWG/AYnLXvjQMpE1iDH0
	 gme5Fx9UYJTFR5g0cvYn3bRAfss1o7gZllDSDgA2lf12CO7aMSPudXkxaBG0KX6+IAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8vF26+f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E44D606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 07:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8vF26+f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19FB1F000DD;
	Sun, 27 Dec 2026 07:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355468;
	bh=MiUBUcnKQbpIFbx0PNGvnx9U711xwKBq2xvbmusUfrQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z8vF26+fO3T3um7sss9ib2n3oIb6Esd1YeDcKxDk4MrG89oPlZna5dcJbS07SBqV+
	 YgH7p2NfSdDqR95AhuabN2rDIMFzy+HbWue3GXO9G93iAyztcUjWpjGJWs2eKY/8Jz
	 WEuQ3akNqLdM6iwNsNxsC2b8kTofKgTkC5m0FPZO9eQc/gREVF86vDvzC3XnCN5sDW
	 c4zNJCCfFsoU1q8ntIYwb+SEEzUmkzJOb3OL7StB/WllyUDjn9Oo2VjFdNprGYC+YI
	 2JcJ21Gewxq12/KVyzQgn1uSCTcvfQJCw36eoKU9ADlJ60aDiOndgql299SzaBVMLw
	 fROEXRyJUj0eg==
Subject:
 Re: [PATCH mptcp-net v3 17/19] mptcp: pm: reset MPC endpoint ID on disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 07:11:07 +0000
Message-ID: <179835546749.3131.11901939666890366712@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-17-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-17-1a7bf2a84b41@kernel.org>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new reset of msk->mpc_endpoint_id in mptcp_pm_data_reset()
  (net/mptcp/pm.c:1234) can be undone by a concurrent endpoint add, so a…

--

mptcp: pm: reset MPC endpoint ID on disconnect

This commit clears msk->mpc_endpoint_id in mptcp_pm_data_reset(), so that the
endpoint ID saved for the initial subflow does not survive a disconnect. With
a stale ID, a reused socket could announce an unrelated endpoint with the ID 0,
and removing that endpoint would also close the initial subflow.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index 96cc74bda8c8b..bf1d8f7ec14c5 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -1231,6 +1231,7 @@ void mptcp_pm_data_reset(struct mptcp_sock *msk)
>  	pm->rm_list_tx.nr = 0;
>  	pm->rm_list_rx.nr = 0;
>  	WRITE_ONCE(pm->pm_type, pm_type);
> +	msk->mpc_endpoint_id = 0;

[Severity: High]
Can this reset in mptcp_pm_data_reset() be undone by a concurrent endpoint
add, leaving a stale mpc_endpoint_id on the disconnected msk?

mptcp_nl_add_subflow_or_signal_addr() checks fully_established and reads the
msk local address before taking the socket lock, and neither is checked again
once the lock is held:

net/mptcp/pm_kernel.c:mptcp_nl_add_subflow_or_signal_addr() {
    ...
		if (!READ_ONCE(msk->fully_established) ||
		    mptcp_pm_is_userspace(msk))
			goto next;

		/* if the endp linked to the init sf is re-added with a != ID */
		mptcp_local_address((struct sock_common *)msk, &mpc_addr);
		mpc_addr.port = 0; /* entries for ID0 don't have a port */

		lock_sock(sk);
		spin_lock_bh(&msk->pm.lock);
		if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
			msk->mpc_endpoint_id = addr->id;
		mptcp_pm_create_subflow_or_signal_addr(msk);
    ...
}

On the other side, mptcp_disconnect() in net/mptcp/protocol.c only clears
fully_established after stopping the timers and after mptcp_do_fastclose()
and mptcp_destroy_common(), shortly before calling mptcp_pm_data_reset().

Could the following happen, with an endpoint being added with the ID 5 for the
local address of the current initial subflow?

CPU0                                  CPU1
mptcp_disconnect()
  [ socket lock held ]
                                      mptcp_nl_add_subflow_or_signal_addr()
                                        fully_established is true
                                        mpc_addr = msk local address
                                        lock_sock() blocks
  fully_established = false
  mptcp_pm_data_reset()
    pm->status = 0
    mpc_endpoint_id = 0
  [ socket lock released ]
                                        mpc_addr matches
                                        mpc_endpoint_id = 5
                                        mptcp_pm_create_subflow_or_signal_addr()
                                          mptcp_mpc_endpoint_setup()

mptcp_mpc_endpoint_setup() is called before the mptcp_is_fully_established()
check, so it would still run on the closed msk:

net/mptcp/pm_kernel.c:mptcp_mpc_endpoint_setup() {
    ...
	if (likely(msk->pm.status & BIT(MPTCP_PM_MPC_ENDPOINT_ACCOUNTED)) ||
	    !msk->first)
		return;
    ...
	entry = __lookup_addr(pernet, &mpc_addr);
	if (entry) {
		__clear_bit(entry->addr.id, msk->pm.id_avail_bitmap);
		msk->mpc_endpoint_id = entry->addr.id;
    ...
	msk->pm.status |= BIT(MPTCP_PM_MPC_ENDPOINT_ACCOUNTED);
}

If the socket was not bound to an address, the subflow source address has been
reset by tcp_disconnect(), so the lookup finds no entry. In that case
mpc_endpoint_id stays at 5, and the accounted bit is set anyway.

The connect path does not appear to clear either field. On the next
connection, mptcp_mpc_endpoint_setup() would then return early and keep the
stale ID.

If that connection uses an address not linked to an endpoint, would this lead
to the same behaviour as described in the commit message? The subflow from
endpoint 5 would be announced with the ID 0, and removing this endpoint would
send an RM_ADDR with the ID 0 and close the initial subflow.

Even when the added address does not match mpc_addr, can the same race leave
the accounted bit set on the closed msk, so that the next connection does not
record its real endpoint ID?

Would it make sense to do both the fully_established check and the
mptcp_local_address() call under lock_sock() in
mptcp_nl_add_subflow_or_signal_addr(), and skip the msk if it is no longer
fully established? Both seem to be needed under the lock, as the socket could
have been disconnected and reconnected while the netlink path was waiting.

>  
>  	rcu_read_lock();
>  	mptcp_pm_ops_init(msk, pm_name);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41%40kernel.org
