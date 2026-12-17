Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491554;
	b=CJekNJk1m2LHMbTPPsFwA3xgtf9Kon8l06NuRfpmJiy1S4T4xfZk5yFi/xxLamV3hkHx
	 DfpIRHrwNrMWC4Cq+4+2J2KjbuYKqL2GCXvQeyGesJqExQTx1q94lf5Jtb1JFasHZknIt
	 /ogov49jKeM2E3e3TCopX4exzZ7SLTqxHYwd6t9FKudJxMT0H9rYFBblRRMNOmPn0hql5
	 G2EIMDhMWe43IrGkLGCP/1hJcmb+vrnPTqxsFxm4XlF7NdqpnfDfgQqgn8CLbH7X3AXOg
	 ctx/xAwG5FPAM+9H5/EinigjgygOV5Uzfpz2ZVrMyCZ/eWpctB4n0r4I9qtIvPatjVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491554;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z3hJ0ffW9R+WeXpf6GaSOGtYF9ZvdXzAcqVWPPkrSPY=;
	b=uTmJG1UdSzKrJfl0N6xVprzGPmnEqclOfKDHFIRNsxC6h8e00mG5jFSexVGyAgtj18Mr
	 oB1xdKDJ0mWdz9gxyaoIUjlh95BnA4kp84OxctM4K/4lZ9BM+QhESUnV5CR/Z8Cu+cFTy
	 isiPEq318kpFhocbMnKaS+xKduJAgDZ8aDt7EDE7zmlKiiXIBZCR8Frtij/QF/bxFx8Yh
	 uWGxaeuvko8zeN60wP1sGx3yuNHM9UW3pRfOrAzj8NyIfcPG1OIoz5Mm2d7SibNebD2YH
	 ls/2Y2N0DXVnmpaDOSR2GdWRmQ99O18VevCUYoAL9Rgwl574uJg5USyapE1rOr6bpEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKtCd8y+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B4A606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 07:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MKtCd8y+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025081F00936;
	Thu, 17 Dec 2026 07:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491554;
	bh=Z3hJ0ffW9R+WeXpf6GaSOGtYF9ZvdXzAcqVWPPkrSPY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MKtCd8y+pv0TBWNymiTJ9ipU84NAtU7BXNxld7LrIomXhKFEfbMShGCmE/VD5APpR
	 e86oqJmyU01ipLPWyiFuDL8JzTFpa/mryzFJuqEbi3FQhMhMb+26CSeT/D0zudo4IZ
	 Nta0VzFjjkX+LxMU0C/y2Ycsoz72j1FmckpJ+pDWpt7oWxxhR4byKDtbokUHXglCp9
	 KpTGfU0eh7CnxODWdOfOLaDmUK4F9sIfWacCwAolDjX3VCPfPVT/OYaL07NMPXhvDj
	 7/AKuy2CBsj3MdyO2kRtuojp0QcP0+/rBLn0TVGg/a+vYTMHTHTTnyEWautlrn3OZT
	 Pl5L87JuojauQ==
Subject: Re: [PATCH mptcp-next v3 4/5] mptcp: pm: kernel: skip not fully
 established msk
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 07:12:33 +0000
Message-ID: <179749155355.3145.4117653470681976779@kernel.org>
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-4-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-4-51bcb67cec7f@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch adds a lockless `!READ_ONCE(msk->fully_established)`
  skip ahead of `lock_sock()` in…

--

mptcp: pm: kernel: skip not fully established msk

This commit makes the in-kernel PM skip connections that are not fully
established. It applies to the loops that run after endpoints are removed
or flushed, and after endpoint flags are changed. The add endpoint path
already does the same check.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 47c6ccb0a29e4..9002109f82353 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1107,7 +1107,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
>  		struct sock *sk = (struct sock *)msk;
>  		bool remove_subflow;
>  
> -		if (mptcp_pm_is_userspace(msk))
> +		if (!READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;
>  
>  		lock_sock(sk);

[Severity: Low]
Before this change, this loop handled every in-kernel PM msk under
lock_sock(). The PM worker reads the pernet endpoint list under the same
socket lock, in mptcp_mpc_endpoint_setup() and
mptcp_pm_create_subflow_or_signal_addr(). So either the worker saw the
removal, or this loop ran after the worker and undid its effects.

With the new lockless skip, can the two sides race like this?

CPU0 (mptcp_pm_nl_del_addr_doit)
    list_del_rcu(&entry->list);
    spin_unlock_bh(&pernet->lock);
    mptcp_nl_remove_subflow_and_signal_addr()
        mptcp_token_iter_next()
        READ_ONCE(msk->fully_established)    <- false, msk skipped

CPU1
    __mptcp_subflow_fully_established()
        WRITE_ONCE(msk->fully_established, true);
        mptcp_pm_fully_established()
            mptcp_schedule_work()
    worker
        mptcp_mpc_endpoint_setup()
            entry = __lookup_addr(pernet, &mpc_addr);  <- still found

On CPU0, nothing between list_del_rcu() and the READ_ONCE() is a full
barrier. spin_unlock_bh() is only a release, and the
refcount_inc_not_zero() in mptcp_token_iter_next() is relaxed. This is a
store-buffering pattern, so both loads can return the old values.

In that case, the worker would do the following for the removed endpoint:

    __clear_bit(entry->addr.id, msk->pm.id_avail_bitmap);
    msk->mpc_endpoint_id = entry->addr.id;

It would also set MPTCP_PM_MPC_ENDPOINT_ACCOUNTED, or create a subflow or
queue an ADD_ADDR for that endpoint. Since this loop skipped the msk,
nothing would undo that later.

The same question applies to mptcp_pm_nl_set_flags_all(). The update in
mptcp_pm_nl_set_flags() is not ordered before the new lockless
fully_established load:

    entry->flags = (entry->flags & ~mask) | (local->flags & mask);

So mptcp_mpc_endpoint_setup() could read the old backup flag while
mptcp_pm_nl_set_flags_all() skips the msk. The MP_PRIO state of the MPC
subflow would then not match the new endpoint flags.

There is no memory safety problem: the entry stays RCU protected until the
synchronize_rcu() after the loop. The window is small and needs
CAP_NET_ADMIN.

The add path, mptcp_nl_add_subflow_or_signal_addr(), already had this
pattern before this patch. It is also still present at the end of the
series; the later patch only replaces mptcp_pm_is_userspace() with
!mptcp_pm_is_kernel().

Is this window acceptable, like the one described in the v3 changelog? Or
should the fully_established check on the del and set_flags paths be done
under lock_sock(), or after a full barrier?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f%40kernel.org
