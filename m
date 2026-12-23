Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045615;
	b=Q87tUBpOJtH3TibiWz1mVMjOeFXuzOjM5B7M+uDuunPYqHTYcAJIfaCXGPQBDs3pR/Ct
	 XdVQS7XzBTIjHK44rTgPkCQtUp+u2h9LOl0bYyw3qtM17FdfNuc9k+NXcg8uP5q1KN2R2
	 aCkiNR+eUaQZgxjksVfTaenye1Q2BTfGn+6oY6mMlUhwtB7/dsYY1ZAQC5s/vCAJYqbSR
	 i14NULzXGFxD9fXXf09J+uGut067TdKLmBBvKIAQMSlkcjPkXPSp/hMG55gV52OjtbCvT
	 Uy4jLVlk2LIh1ANPg2IiNNqD6zhaJeWw1JfOHb5Tu/ISiGeyrsntCMKKyC2FYDeT1ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bl2NFQl2UpkyQz5ByhSBOYYGhoFNmxxf4XyEAOpRWYA=;
	b=yo8K4yTwUBdmwUw+PA5b9AxG5DbitvVqIAubS7UrgqrkOz+4gXts7G0Hj3c3K5t99Sgg
	 MkKLS7lddtcA/LoMbwl3gyGrWedz+IfFzWI0/a4t3Fs1TxLwXyZIKaEk0ZBvdCyC7Rd9a
	 jsMtypJapxS38XuLbr42fsU+89rfE9r0GqP6Ts0IMIJTs9RStFs/yeFM/TtDHywtq2tpA
	 /iPyROmmRZfgdeFXihVQBakF/OnnxUmG7PTlZKapC6zZ/Lx/cZQejX9Zym+d/whOmWmj3
	 RnbfD/rdXKqkKgPL5LKchiRzODObsw9NWTze2ht+i1Olhmao0WZdD/J/3le51mqgsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WovrNoyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5785606A31F
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 17:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WovrNoyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6CB1F000D9;
	Wed, 23 Dec 2026 17:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045615;
	bh=Bl2NFQl2UpkyQz5ByhSBOYYGhoFNmxxf4XyEAOpRWYA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WovrNoyhge0OBT/+N0xOVCIkdzJTRv3jIS96mySsMXLjRNfC+F/NB6tiLayPaI01o
	 1L6AhDbmRGrbrnX1ivOTKPeSfbsjef7smBwDwbmxqLp0j2Q8J73hXIqbN0emsEvM/T
	 cc4lD5TfTc9bb1/pL/toAb/X6aSGvnDXe9+zb80DzWtQsMls9a5P96eYzesK5XpRYX
	 owY/CIMRjfBQlRpiK5UiPht2DZT6fznuFK4a7rIHxwgzxw52OZ24a9Jv9oLFomKScj
	 PThMbaJzh4ASYDcnRxgK1eQWPbj++LAbnr3fK/1I7/AD7zEJs+pGTAqtNlzQWjpWiD
	 Vp+MS14o74+cA==
Message-ID: <sashiko-outbox-286452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v2 14/16] mptcp: pm: userspace: cap
 extra_subflows on Netlink subflow creation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-14-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
 <20261223-mptcp-cmason-fixes-extract1-v2-14-92406df01764@kernel.org>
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
Date: Wed, 23 Dec 2026 17:06:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: mptcp_pm_close_subflow() sets accept_subflow on
  userspace PM
--

commit eb8f837c8d151a8b7e3843c986143f6f9af9330f
Author: Quanye Yang <quanyeyang@proton.me>

mptcp: pm: userspace: cap extra_subflows on Netlink subflow creation

This commit caps msk->pm.extra_subflows at MPTCP_PM_MAX_EXTRA_SUBFLOWS in
mptcp_pm_nl_subflow_create_doit() before appending the local address, and
rolls back the increment if mptcp_userspace_pm_append_new_local_addr()
fails.

Link: https://lore.kernel.org/all/20260902-mptcp-pm-extra-subflows-v1-1-685=
40a866e5a@proton.me/

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 597261238d673..ca501078ace7d 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -415,26 +415,31 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff =
*skb, struct genl_info *info)
>  		goto create_err;
>  	}
> =20
> +	lock_sock(sk);
> +
> +	spin_lock_bh(&msk->pm.lock);
> +	if (msk->pm.extra_subflows >=3D MPTCP_PM_MAX_EXTRA_SUBFLOWS) {
> +		spin_unlock_bh(&msk->pm.lock);
> +		GENL_SET_ERR_MSG(info, "too many extra subflows");
> +		err =3D -ENOSPC;
> +		goto release_sock;
> +	}
> +	msk->pm.extra_subflows++;
> +	spin_unlock_bh(&msk->pm.lock);
> +
>  	err =3D mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
>  	if (err < 0) {
> +		mptcp_pm_close_subflow(msk);
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
>  				    "did not match address and id");
> -		goto create_err;
> +		goto release_sock;
>  	}

[Severity: Medium]
Can calling mptcp_pm_close_subflow() here permanently latch
msk->pm.accept_subflow to true on a userspace PM socket?

If mptcp_userspace_pm_append_new_local_addr() fails while extra_subflows
is below the in-kernel PM limit (default 2), __mptcp_pm_close_subflow()
sets msk->pm.accept_subflow to true.  Userspace PM sockets return early in
mptcp_pm_allow_new_subflow() and never clear that flag.

Because mptcp_can_accept_new_subflow() accepts a true accept_subflow
unconditionally, it then bypasses mptcp_userspace_pm_active() when no
userspace PM daemon is listening.  Syncookie MP_JOIN SYNs skip early
rejection in subflow_check_req(), write join_entries[], and send SYN-ACK.

Guarding WRITE_ONCE(msk->pm.accept_subflow, true) with
!mptcp_pm_is_userspace(msk) in __mptcp_pm_close_subflow() would prevent
this here and on shared error paths like __mptcp_subflow_connect().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-mptcp-cmas=
on-fixes-extract1-v2-0-92406df01764@kernel.org?part=3D14
