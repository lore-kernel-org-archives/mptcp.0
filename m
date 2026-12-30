Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634732;
	b=drgWNMV+S1ecDwgs7xG0aruSMLNboZdw16Bvz3mx4QufOafuU0phE/H76sS3jiol3+19
	 fjzDHBnFgvzNyZn3bL4rp5mPo5vpbGE9IIiJtdOqkmAjoX0lDMyj1wQWu6iiZqHPZBJLy
	 FA2QV5bFiCP+F8Vs+lSI4QNtKq9y2vvy6m8KkjpwcOHj0n3fq48sBQ0oHeXwWnjFaVAri
	 pAj1x9yEgcGrOrKKHyD/4XObWJf47qawH1Bxj8CpSQKCneZRQ7Va8y08GdcBs85uyN1pB
	 XMHH28qRaWqdPSQOXsQe6/7bmpQfTkKwWr4XYo3myu1fXwgA6k6MJtD4v9B2k93CdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634732;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Olp7VOBNhvI5ENr3PDuC9Ifd34qUOdlDv1FtYRrV2CE=;
	b=2YnYssSLhVwZ0AycKphkqojGBlXqQ+v7l44mBdovIUSsd1HAvHNB6plxPyCGjdk2PM7O
	 gw/nWVn7X169B28TcOIdZKduMegqAmL31ilmDFYvJhyR1kRsA5KZAPOTva1FKOuHNqmw8
	 MYnde8VwfmohJFFrszqWwr4PieURY46hMZ21IpQTiPwKpkdmpjjTbZv5ddWDBGEq9Xrzp
	 J3EqJ2DRLwrCSbyeEQHPR5NuE4ImgSAbjeT55rBC2u9IVzjjizFF1TLUCt4qx3CtX1PrD
	 82U6ZlS1YJHwyeP9/XLH+byBj32/pbczT+qyR+2vNmI5PHpFfA+uFqzkWj4kWz/iUdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3ZPMSbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D6E606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 12:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3ZPMSbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 537961F000E4;
	Wed, 30 Dec 2026 12:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634732;
	bh=Olp7VOBNhvI5ENr3PDuC9Ifd34qUOdlDv1FtYRrV2CE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G3ZPMSbUIv1FBiiG1TjiHWR/YoORgqIfU2//THO0o2U71TRLjF7Edgf6/Nl3dKtAL
	 xj/9cUxt85c87C3q5YYfsc2S1fLHUcXh4idfkEFr0Q9l/ckWzMnqb9DOh9/wwoVP6t
	 SY/btkJ3P6CAqLQZd0ZG319SjJWkvd8AA3jtr5jTwMGh6qecUiTrMDx7RsMKO/H4W3
	 MG6fTxUh4fe0gw5cpWqjxxeJ/P7QNoPXGKpn6opyknQMhwXp/BNHH2csxuKO0B1GSl
	 qj6zWGfJ6mZIY/dWjTts+r1bVgSoNEMNT72/Sip8tmkDHxSVtw8mqqYQFQL1QGLh7Z
	 IvluDqe7+iVnw==
Subject: Re: [PATCH mptcp-net v4 14/19] mptcp: pm: bound extra_subflows
 admission on userspace PM
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Wed, 30 Dec 2026 12:45:31 +0000
Message-ID: <179863473187.3131.1682549393162122801@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-14-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-14-de3bfa0879d9@kernel.org>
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

- [Low] The early admission check mptcp_can_accept_new_subflow()
  (net/mptcp/subflow.c:96-102) was not updated for the new userspace-PM…

Pre-existing issues:
- [Medium] At this commit, the new MPTCP_PM_MAX_EXTRA_SUBFLOWS bound only
  covers the passive MP_JOIN path in mptcp_pm_allow_new_subflow()…

--

mptcp: pm: bound extra_subflows admission on userspace PM

This commit stops mptcp_pm_allow_new_subflow() from accepting new MP_JOINs on
userspace PM sockets once extra_subflows has reached U8_MAX - 1. This prevents
the u8 counter, and mptcpi_subflows_total derived from it, from wrapping on
that path. Subflows created via Netlink are left to a following commit.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index d23589ba4f949..765a8f579a1f4 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -557,9 +557,11 @@ bool mptcp_pm_allow_new_subflow(struct mptcp_sock *msk)
>  	if (mptcp_pm_is_userspace(msk)) {
>  		if (mptcp_userspace_pm_active(msk)) {
>  			spin_lock_bh(&pm->lock);
> -			pm->extra_subflows++;
> +			ret = pm->extra_subflows < MPTCP_PM_MAX_EXTRA_SUBFLOWS;
> +			if (ret)
> +				pm->extra_subflows++;

[Severity: Low]
Should mptcp_can_accept_new_subflow() in net/mptcp/subflow.c also look at
this new limit?

For a fully established userspace PM socket, it still returns true whenever a
daemon is listening, whatever the value of extra_subflows:

net/mptcp/subflow.c:mptcp_can_accept_new_subflow() {
	return mptcp_is_fully_established((void *)msk) &&
		((mptcp_pm_is_userspace(msk) &&
		  mptcp_userspace_pm_active(msk)) ||
		 READ_ONCE(msk->pm.accept_subflow));
}

With 254 extra subflows and SYN cookies in use, a new MP_JOIN SYN then seems
to go through:

subflow_check_req()
  mptcp_can_accept_new_subflow()         <- returns true
  subflow_init_req_cookie_join_save()    <- join state saved, SYN-ACK sent

and on the third ACK:

subflow_syn_recv_sock()
  mptcp_can_accept_new_subflow()         <- returns true again
  mptcp_finish_join()
    mptcp_pm_allow_new_subflow()         <- returns false, reset

The join is still refused and the counter doesn't wrap, but only after the
SYN-ACK has been sent and the child socket created. Before this patch, both
checks had the same userspace PM condition.

The in-kernel PM doesn't have this mismatch when its limit is reached through
MP_JOINs, because accept_subflow is cleared at that point.

Would a lockless check in the userspace branch of
mptcp_can_accept_new_subflow() make the two agree, e.g.:

	READ_ONCE(msk->pm.extra_subflows) < MPTCP_PM_MAX_EXTRA_SUBFLOWS

>  			spin_unlock_bh(&pm->lock);
> -			return true;
> +			return ret;
>  		}
>  		return false;
>  	}
> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 085aa00182228..289a9235533f4 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -233,6 +233,9 @@ enum mptcp_addr_signal_status {
>  /* max value of mptcp_addr_info.id */
>  #define MPTCP_PM_MAX_ADDR_ID		U8_MAX
>  
> +/* mptcpi_subflows_total, also a u8, counts the initial subflow as well */
> +#define MPTCP_PM_MAX_EXTRA_SUBFLOWS	(U8_MAX - 1)

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can
extra_subflows still go past this maximum via the userspace PM Netlink path?

mptcp_pm_nl_subflow_create_doit() increments the same u8 counter without
checking any limit:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
	...
	spin_lock_bh(&msk->pm.lock);
	msk->pm.extra_subflows++;
	spin_unlock_bh(&msk->pm.lock);
	...
}

With extra_subflows at 254, a first MPTCP_PM_CMD_SUBFLOW_CREATE takes it to
255. If the initial subflow is present, mptcp_diag_fill_info() then truncates
mptcpi_subflows_total to 0:

	info->mptcpi_subflows_total = info->mptcpi_extra_subflows +
		__mptcp_has_initial_subflow(msk);

A second one wraps extra_subflows to 0. The new check in
mptcp_pm_allow_new_subflow() would then pass again, and the WARN_ON_ONCE()
guards in mptcp_pm_subflow_check_next() and __mptcp_pm_close_subflow() could
fire on the next subflow close.

The command needs CAP_NET_ADMIN in the user namespace owning the netns, so a
remote peer cannot cause this wrap alone.

The commit message says this path is handled in a following commit, and it
does look resolved later in the series by "mptcp: pm: userspace: cap
extra_subflows on Netlink subflow creation". That commit checks the same limit
under pm.lock before the increment, and returns -ENOSPC.

The WARN_ON_ONCE() guards are also replaced by a clamp and a rate-limited
pr_warn() in "mptcp: pm: tolerate extra_subflows reset on disconnect".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9%40kernel.org
