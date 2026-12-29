Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547253;
	b=rnql+X1mikyDCw3UwOLs+I4RkZUXSBktxh/rYVJPexVahWEHaRCqZmVnoexZdc3EzrhF
	 rDg/Vy4Czko7rVTd3w/snJMiQ26mmmtAHhy5g/XcpaagSdYCckzGlCHI8EcbQNGakncqq
	 AMzk7eBdyLI5DHsVW1KZA5OK4Xje3DeQbkdDvBbr4vtTUkGRy5yfh//Io9S0+Qo3ZfCWw
	 BFciOt4rTfUoG/Nal155AQ7W/oJ6d9rXy7bF8c6YaW1lsj0/tpTocG+iDsnWSwMYUXm8D
	 1kkAMAjOgoZgix6JO9LqRFMLyYTAlnoFHckE68JHBW7FttQL2rBqmzbN1pcac+vDDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GDpQEa0IDR/KGG896lxOypyQ4xPwn/oYau7kcuFyIe4=;
	b=eS4gLETZ4aUy0GsS8bnAaRGCdG8hko0brTobskvnFK9tGMb+ak0+Z/hnretKtfMwdu+/
	 oaylPNwmyhChnTW27eLVaqALu0+2dpQM4ugtG7UmDtxExbYW/AO/RfioviRLZWkgbK84M
	 BUBiPP6pYcdudYZkS8v1sCjwdCu029BLemz0u9uv0ss76FZIzfMEp7zkWRBubE61Zd96o
	 RMdyw4rYRITiwuCFxBWIYPXKiOv8SQtx/mZ9Wa6pLbDXfQYsHbnxkb6mHfO6D+8K4mtUV
	 4Bu1/+78pvyAepLcHY5umOKYU4iA7moLjBqOrsir46Smgg6GIyHOtxpFI3F/DVQXwFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4ilK3fP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E40606A682
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4ilK3fP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D07A1F000DB;
	Tue, 29 Dec 2026 12:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547253;
	bh=GDpQEa0IDR/KGG896lxOypyQ4xPwn/oYau7kcuFyIe4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=J4ilK3fPqMSK9M9HdRn/2D4qCjrFXrA9X5zeNZGrrBBrGNBhTLwaj4ILXYd6Xb4sE
	 2EB7YVRhOwV8KR1JkEdN9RcKh9OqWF2uUUbB3/5pemF3Cx+EVWP03VD5tRZYjItkMk
	 j84b8GsMbgIDJ0NlfKCCeIUyQw1UpWtZMFNlUIKBmp71GdkngjPPS1GWaB0caCTyFB
	 azjCgqfW+EN8kPpHKiaxpScR/Vef/PtG2czKgH/hGhiIH4JV4nOXgxgQEQDGPg15WF
	 0N2bfNfr92WtRW3/fcL4zDGkto3RbKhr7p7KSulh/4ZuThjHtOfsBQXr1c701sp0a/
	 R8N0n/YG3Nziw==
Message-ID: <sashiko-outbox-291515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v10 17/19] mptcp: pm: userspace:
 keep addr on subflow destroy
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-17-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
 <20261229-mptcp-pm-userspace-id0-case-v10-17-446ff86ebfbd@kernel.org>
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
Date: Tue, 29 Dec 2026 12:27:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: passive subflow_create races with
  mptcp_pm_userspace_add_id0()
--

commit 9a549b7f75c302a8e48665567b7befb7f868ad8f
Author: Geliang Tang <geliang@kernel.org>

mptcp: pm: userspace: keep addr on subflow destroy

This commit stops deleting local address entries on subflow destroy,
keeping them until MPTCP_PM_CMD_REMOVE.  It also drops the ID0 exception
in mptcp_userspace_pm_delete_local_addr() and requires the connection to
be fully established in mptcp_pm_nl_subflow_create_doit().

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 825ea9a28353d..840881d000c9f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -135,16 +133,10 @@ static int mptcp_userspace_pm_delete_local_addr(str=
uct mptcp_sock *msk,
>  	if (!entry)
>  		return -EINVAL;
> =20
> -	/* Linked to the initial subflow: only removed with RM_ADDR */
> -	if (is_init_id0(entry))
> -		return 0;
> -
> -	/* TODO: a refcount is needed because the entry can
> -	 * be used multiple times (e.g. fullmesh mode).
> -	 */
>  	list_del_rcu(&entry->list);
> +	if (!is_init_id0(entry))
> +		msk->pm.local_addr_used--;
>  	sock_kfree_s(sk, entry, sizeof(*entry));
> -	msk->pm.local_addr_used--;
>  	return 0;
>  }

[ ... ]

> @@ -448,6 +440,13 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *=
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
>  	err =3D mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
>  						       &is_new);

[Severity: Low]
Can a passive connection still lose its initial ID0 entry if
MPTCP_PM_CMD_SUBFLOW_CREATE races with subflow_syn_recv_sock()?

On passive sockets, mptcp_sk_clone_init() publishes the token, marks the
connection fully established (when OPTION_MPTCP_MPC_ACK is set), and
unlocks nsk before subflow_syn_recv_sock() calls
mptcp_pm_new_connection() -> mptcp_pm_userspace_add_id0().

CPU0 (softirq)                    CPU1 (netlink)
subflow_syn_recv_sock()
  mptcp_sk_clone_init()
    mptcp_token_accept()
    __mptcp_subflow_fully_established()
    bh_unlock_sock(nsk)
                                  mptcp_pm_nl_subflow_create_doit()
                                    mptcp_userspace_pm_lock_sock()
                                    mptcp_is_fully_established()
                                    mptcp_userspace_pm_append_new_local_add=
r()
  mptcp_pm_new_connection()
    mptcp_pm_userspace_add_id0()
      /* ID0 already exists */
                                    __mptcp_subflow_connect() -> -EINVAL
                                    mptcp_userspace_pm_delete_local_addr()
                                      <-- drops ID0 entry

Because an unaccepted passive socket has sk->sk_socket =3D=3D NULL,
__mptcp_subflow_connect() -> mptcp_subflow_create_socket() fails with
-EINVAL, and the is_new rollback deletes the ID0 entry now that the
is_init_id0() guard is gone.

The connection is left without its initial ID0 entry, so later
MPTCP_PM_CMD_REMOVE or MPTCP_PM_CMD_GET_ADDR requests for ID 0 fail with
-EINVAL and another address can claim ID 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mptcp-pm-u=
serspace-id0-case-v10-0-446ff86ebfbd@kernel.org?part=3D17
