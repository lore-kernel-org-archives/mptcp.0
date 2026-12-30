Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657629;
	b=ZMLb34c71YKBYo1lZ0em7ML0Q/JNfhHsx8/3rTD86XytzSGme2lzdPiyMoC8YVw0ydlM
	 EZ7AXfPZxHWbNn9mAd6ZnhsXszqDIi9xayv/YVuZeDYmXxmrLFmec6tGnVya7mzcfcXNG
	 gZeLgK0Ud2kXNxfe9rvXe3b/bq1a/rkLW77pcoZVzC/DYA3hw+d8z2I9K+5aTrPRP4hwF
	 PCjqOzekDPuru2dK4E7/vMC9Sldmy3swWDEbm7Rcc7x0RFI81GcjfzL9WoIRewS3L07Fj
	 0v+ks3hK065SBoiW8zFiWanh5sx/BYRyRPQ+l4cx8L6i52aan1XE8RG5PwcB67YIvPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JL4h1T+vaKMgKgCVu5RwZaaQKhMrraaNoa4amtrjD6k=;
	b=pkLpDc7d7DoYQadOd+bmyCVV3ue7DRSfwjJEQBTifjLeuFlQ8la9pQUAjyxCgn4hThY6
	 nxXRzO+S1H2QrOxtKbIsPUSR626rVlx27ZquqcX2xMk9TaHZ45lLgC6uHZbZJUwmou2LG
	 MXWOwpCpH9oI7fIsxdjchA0Y1Vx+lmg/XQEOjZ3z9Z6UdnKtxKvNEtRhQZue4ssVv+ugX
	 hhFLdSKYp/MhlhBAIJfvMMb3aBmUemBgHfgP2BtVGR7WJbCE7OySb+dlrH8Jovv9ADSNG
	 +OhR+F/HmLb9s4ejFkkBBEHvI+FryEZJCAW0X7Li5T8mxiqU4M+ZyMZSZt3uxz5IHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOpXHk52;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD18606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 19:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOpXHk52
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 276391F000DB;
	Wed, 30 Dec 2026 19:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657629;
	bh=JL4h1T+vaKMgKgCVu5RwZaaQKhMrraaNoa4amtrjD6k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EOpXHk527quluJ6V2G3TnFxkH0XWVUYiheytXh8DRScoVX6ULREKDnoh1FcMd7kH7
	 v5lRQ5nLjdIpHF6ZPSmC8LJHW/ExPcjlqaWqu84CoDdinDPTmTlN20mBPVPV2Ul6SZ
	 o9223DHE9vJXd5p587HX+HG8D5ZphQWccsM8fCHuNcTthe6GPrFxfA/wYMXOnrJHm3
	 tSLMee0nM1KH8VxT+aZNIn0uVQm1dC0nGkZzyTKOiUIKaEhVcTTCqAVYmQ7cBh/+oR
	 Px3iQWj2c8aa0w5pUxzynWIPZdgwXEPkTrDJNQiyL7KfgR8mo2vQS41mO8hvhlho7T
	 tES/9Nc0xS9mw==
Message-ID: <sashiko-outbox-293240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v11 19/21] mptcp: pm: userspace:
 keep addr on subflow destroy
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-19-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
 <20261230-mptcp-pm-userspace-id0-case-v11-19-22f201fcdea3@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 19:07:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: passive subflow_create races with
  mptcp_pm_userspace_add_id0()
--

commit a5163434689d6bcd26f933a5d6ff56c1bb5e4e29
Author: Geliang Tang <geliang@kernel.org>

mptcp: pm: userspace: keep addr on subflow destroy

This commit stops deleting local address entries when destroying a subflow
with the userspace path manager, keeping them until an explicit REMOVE
command.  It also drops the ID 0 exception from
mptcp_userspace_pm_delete_local_addr() and adds a
mptcp_is_fully_established() check to mptcp_pm_nl_subflow_create_doit().

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 23f99046f5aae..399c67ddeafc9 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -443,6 +435,13 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *=
skb, struct genl_info *info)
>  		goto create_err;
>  	}
> =20
> +	/* Too early: the entry could be the one of the initial subflow */
> +	if (!mptcp_is_fully_established(sk)) {
> +		err =3D -ENOTCONN;
> +		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
> +		goto release_sock;
> +	}
> +
>  	spin_lock_bh(&msk->pm.lock);
>  	if (msk->pm.extra_subflows >=3D MPTCP_PM_MAX_EXTRA_SUBFLOWS) {
>  		spin_unlock_bh(&msk->pm.lock);

[Severity: Low]
Can this race with mptcp_pm_userspace_add_id0() on passive connections and
delete the initial ID 0 address entry?

In subflow_syn_recv_sock(), mptcp_sk_clone_init() publishes the passive
socket in the token hash, sets msk->fully_established, and unlocks nsk
before mptcp_pm_new_connection() calls mptcp_pm_userspace_add_id0():

CPU0 (softirq)              CPU1 (netlink)
subflow_syn_recv_sock()
  mptcp_sk_clone_init()
    mptcp_token_accept()
    __mptcp_subflow_fully_established()
    bh_unlock_sock(nsk)
                            mptcp_pm_nl_subflow_create_doit()
                              mptcp_is_fully_established() -> true
                              mptcp_userspace_pm_append_new_local_addr()
                              (inserts ID 0 with is_new =3D true)
  mptcp_pm_new_connection()
    mptcp_pm_userspace_add_id0()
    (ID 0 already exists)
                              __mptcp_subflow_connect() -> -EINVAL
                              mptcp_userspace_pm_delete_local_addr()
                                <-- deletes ID 0 entry

Because the passive socket is not accepted yet, sk->sk_socket is NULL and
mptcp_subflow_create_socket() fails with -EINVAL.  Without the is_init_id0()
guard in mptcp_userspace_pm_delete_local_addr(), the is_new rollback path
removes the ID 0 entry that mptcp_pm_userspace_add_id0() relied on.

The connection is then left without its initial ID 0 entry, so subsequent
MPTCP_PM_CMD_REMOVE or MPTCP_PM_CMD_GET_ADDR requests for ID 0 fail with
-EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-pm-u=
serspace-id0-case-v11-0-22f201fcdea3@kernel.org?part=3D19
