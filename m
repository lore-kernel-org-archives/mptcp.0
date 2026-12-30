Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657180;
	b=QBusOuWPz9xQ1HFAX73AijuHOjgJGnl87bCin24eRfwdbYaZuTRjYgOg37CSlOHHSFKP
	 HKDZkJfoe1G6U9bV4Bid/Nx5OXZIRQTJnyuEv9xFqZGetzKKxoofwON9NTNrGj28DWZiu
	 /H+g2gCct++QPO9a30uPEgmZswdB2x4b4I29pu0eKkJ5AhTGtWlze2Mp7vB95CGtaH7ys
	 GLLquk706Z3sLYTK91E4cFVtINw/ElcKdR6S5MepWCPkNaIXtAj8igwzUkRM3LWWT4kW0
	 iTABPw784g9oldyYQ6DrG05kwH0PI+0TJcI4tZFb9nNf2cE9OHUb9nqCSP8zFiwHpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rjELkTzQQmuZVH9HTyAQqpKS8Ma2RqBlRAHAjAOi+x4=;
	b=gzOQg2p69t/f4/+C5z5Go56QUXO5gmLHre8rQWLbD3pv4yQWCJy375kj3OQ5A7cHYwdE
	 xHw7NYjaIYPKoUTS1zzS+Lc0q2zb6byflVgqoBBoGhKMTDwIDtNCgiyxl983CCAL8KVJG
	 tKx+sjNfbvktH44l3/UsMeOJwzw79a7Ue9RS9GzWwAun2rGFj+pAYwHN3cSN2Eyo4VmGD
	 FQClj9BoWiYEacvx311399uxLw7eChtsoi8O+xVLV0nosCjqDFBkmtodU84AEi6CA3R/T
	 SfOIpcjZ7Gjj3LpZpWspmlal+BDzKWjLWifJSilssbkpVyG4GeH8yjxk6C26VlIb0rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA3QmxYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F225D606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA3QmxYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4B91F000DB;
	Wed, 30 Dec 2026 18:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657179;
	bh=rjELkTzQQmuZVH9HTyAQqpKS8Ma2RqBlRAHAjAOi+x4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YA3QmxYffp4+Vj7VF9Vz/XX1ZFmhkYxjmVcZaDM8mcTaDszoEbX2Utop3gSxqKzm7
	 ZxeMCMqI1GSgmH0GV99xwUnrBhLSVePc9pmh9lvO/2+6nCTN+v4qHm3j2KrP8Shol8
	 7PsVZzI9Iqxc17xAiYVElY1g5kDm+wKIqJ9vIf1z+FRxECNOe041dbsConEW7DdJ/S
	 sHfIT5yReIFQDv+dBXwNE2av+qJ2c+6Hz8EeS36dje/NleufhHiVJtWzOMahphR2MB
	 2guAoOa/hvgcPvRL5gWRhE+QycXzpIDYXWZGrjfALxCqwgCdi24N118pRGtfsDY3tR
	 AJN5H/wqqXnjQ==
Message-ID: <sashiko-outbox-293227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v11 11/21] mptcp: pm: userspace: no
 cmd after a disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-11-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
 <20261230-mptcp-pm-userspace-id0-case-v11-11-22f201fcdea3@kernel.org>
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
Date: Wed, 30 Dec 2026 18:59:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: token 0 bypasses disconnect check in
  mptcp_userspace_pm_lock_sock()
--

commit d46b8b07ec8c0b0c608333f1e64d478d7ed70737
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no cmd after a disconnect

This commit adds mptcp_userspace_pm_lock_sock() to re-verify msk->token
after taking the socket lock in userspace PM netlink handlers, preventing
commands from running on a socket that was disconnected and reused.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 77d2ca6bf30d7..439ea570aa77b 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -219,6 +219,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_soc=
k(const struct genl_info *in
>  	return msk;
>  }
> =20
> +/* Only if not disconnected in the meantime: not for the next connection=
 */
> +static bool mptcp_userspace_pm_lock_sock(struct mptcp_sock *msk,
> +					 const struct genl_info *info)
> +{
> +	struct nlattr *token =3D info->attrs[MPTCP_PM_ATTR_TOKEN];
> +	struct sock *sk =3D (struct sock *)msk;
> +
> +	lock_sock(sk);
> +	if (nla_get_u32(token) =3D=3D msk->token)
> +		return true;
> +
> +	release_sock(sk);
> +	NL_SET_ERR_MSG_ATTR(info->extack, token, "invalid token");
> +	return false;
> +}

[Severity: Medium]
Can passing token 0 bypass this disconnect check when racing with
mptcp_token_destroy()?

Because mptcp_token_get_sock() does not yet reject token 0 in this tree,
a netlink request with MPTCP_PM_ATTR_TOKEN =3D 0 hashes to bucket 0 and can
match a socket whose token was just zeroed by mptcp_token_destroy() during
RCU traversal:

CPU0 (disconnect)               CPU1 (PM_CMD_ANNOUNCE, token 0)
mptcp_disconnect()
  mptcp_token_destroy()
    __sk_nulls_del_node_init_rcu()
    WRITE_ONCE(msk->token, 0)
                                mptcp_userspace_pm_get_sock()
                                  mptcp_token_get_sock(..., 0)
                                    READ_ONCE(msk->token) =3D=3D 0 <-- matc=
hes
                                  mptcp_pm_is_userspace(msk) =3D=3D true
  mptcp_pm_data_reset()
    memset(&pm->reset, 0, ...)
    WRITE_ONCE(pm->pm_type, ...)
  release_sock(sk)
                                mptcp_userspace_pm_lock_sock()
                                  lock_sock(sk)
                                  0 =3D=3D msk->token  <-- bypasses check
                                mptcp_pm_announced_alloc()

Once mptcp_pm_data_reset() clears MPTCP_PM_DESTROYING, 0 =3D=3D msk->token
succeeds and mptcp_pm_nl_announce_doit() can inject stale local address
entries, anno_list timers, and MPTCP_ADD_ADDR_SIGNAL onto the disconnected
socket so they persist into the next connection.

If net.mptcp.pm_type was switched to kernel PM before mptcp_disconnect(),
mptcp_pm_data_reset() updates pm->pm_type to kernel PM while msk->token
stays 0, so the injected anno_list entry can later trigger
WARN_ON_ONCE(mptcp_pm_is_kernel(msk)) in mptcp_pm_announced_alloc().

Similarly, an unprivileged local user in the same netns can send
MPTCP_PM_CMD_GET_ADDR (which omits GENL_UNS_ADMIN_PERM) with token 0 while
racing with mptcp_check_fastclose() to read another socket's userspace PM
address list without knowing its token.

Checking that the token is non-zero and re-checking
mptcp_pm_is_userspace(msk) inside mptcp_userspace_pm_lock_sock() would
avoid depending on another series to reject token 0 in
mptcp_token_get_sock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-pm-u=
serspace-id0-case-v11-0-22f201fcdea3@kernel.org?part=3D11
