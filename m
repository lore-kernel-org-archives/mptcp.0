Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111532;
	b=nC2zbHCTcYFeKoqH4VEJbUM55/2pt8zWLLa2hftw+b0rbifLXjLx5OA5pRHst9r0kyB4
	 T89n0JhwZlz9tixNjGpVYGT6LLrRkBC5KwSrdymimxY99vpBZNcj3hbpS4/iSIMYFw/37
	 +1s0pTF4dZkCsF2giafs6iXF/hRA3eOKg9D+M1T0NhMTCEuXtChfR2oKj0hSJRsXNpq21
	 027vG6GGZONow+r1gHlPQwH3wPtioy3x9a509xLNwyvQUebUKPIWpsem+fA1NhGwqwJcb
	 5wiEVSm2DF24Ah38OohW/bcZs4NUGp5qq/fb+vsKhGPwnsBb7aJHNlZxznLqow1MpxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g9p+54Hvxird9+Chg7tWbuwLcT760kkgD73ZS8ZjgAo=;
	b=F40rOj/c1CFzqY++PHRuWwQWUrNGQPZ+JLJeUqkRNecIj7fmqu4MRWsEkVacCxOXhqGf
	 r+mZZ7+TMCAEIWZN0UD5PrcndhNboIb+keZjlHus6Q2eMxEZ1hSjNpcXaPlW3lBrpsrEF
	 AYNPOwwy2uC+WoFCr4Ew7HyOznt1Y1wfY1Nkf0LksysTSUE9/G9HG0LJgUc1mjiKlNktR
	 BQa2YCMxKrsngGjD0eKD4gHn4O9rTAuvKapukA4l452oumc8y71ASJ55QDHzG4UXQXH8T
	 2rCLrssXL2TeKh4sieFL4pVSakYcHR/w+scZbTMx+x/VqSdhNvgFmA4IZZxGGF1RCKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/L3Q9Wh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F0F606A31F
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/L3Q9Wh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2B11F000D9;
	Thu, 24 Dec 2026 11:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111531;
	bh=g9p+54Hvxird9+Chg7tWbuwLcT760kkgD73ZS8ZjgAo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=D/L3Q9WhumCl7slxQqlCZwpJvLy45k/ZhAv1+DF7uGdiOO1+uQIh6tiSWZLro129b
	 TPmKwuYqDQMbYCNzfYshPYN3OzKK1/2uiyVyTSydrvh0Z+BNSful8l9Cw+B+Z0vkA5
	 NqS9Dw9lVwqwN5d1QmuPQTUQ3IK0gYxLuWHnTMKmfGDQJXFqq+L4WTK7SJjLqsOAt1
	 +JBn3+luHelOlYXImYyt1YeroQONA1o0Xw/xHulEu7XhpOlFsz8sH4Oo8D6MxTwuHk
	 YHjftEEy4gR9HCt7aTcEhDcw7z1UfOzL+YSUu3m0Fne8p7fGTWaV2On7O+KBVgcl4w
	 1nGO73us4sJhw==
Message-ID: <sashiko-outbox-287238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v9 09/19] mptcp: pm: userspace: no
 cmd after a disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-9-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-9-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:25:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: token 0 bypasses disconnect check in
  mptcp_userspace_pm_lock_sock()
--

commit 76d5bdf4a4f30b082f7ab15e8404547bea282fb2
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no cmd after a disconnect

This commit adds mptcp_userspace_pm_lock_sock() to verify that msk->token
still matches MPTCP_PM_ATTR_TOKEN after acquiring the socket lock, so
userspace PM commands are not applied to a disconnected or reused socket.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 3fd0eb96e2018..6e8332b9daf58 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -225,6 +225,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_soc=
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
Can a netlink command with token 0 bypass the disconnect check here?

Neither mptcp_token_get_sock() nor mptcp_userspace_pm_get_sock() rejects
token 0, and mptcp_token_destroy() zeroes msk->token right after RCU
unlink while sk_refcnt is still non-zero.  A concurrent RCU lookup for
token 0 on hash bucket 0 can therefore match a disconnecting socket:

CPU0                                  CPU1
mptcp_disconnect()
  mptcp_destroy_common()
    mptcp_token_destroy()
      __sk_nulls_del_node_init_rcu()
      WRITE_ONCE(msk->token, 0)
                                      mptcp_pm_nl_announce_doit()
                                        mptcp_token_get_sock(net, 0)
                                          /* scans token_hash[0] under RCU =
*/
                                          READ_ONCE(msk->token) =3D=3D 0
                                          refcount_inc_not_zero_acquire()
  mptcp_pm_data_reset()
  release_sock(sk)
                                        mptcp_userspace_pm_lock_sock()
                                          lock_sock(sk)
                                          0 =3D=3D msk->token  <-- bypasses=
 check

After mptcp_pm_data_reset() clears MPTCP_PM_DESTROYING and reloads
pm_type, mptcp_pm_nl_announce_doit() can add entries to
userspace_pm_local_addr_list and anno_list, arm the retransmit timer,
and leave stale PM state on the disconnected socket.

If pm_type switched to kernel PM during the reset, a later announcement
for the same address can also hit WARN_ON_ONCE(mptcp_pm_is_kernel(msk))
in mptcp_pm_announced_alloc().

Rejecting token 0 in mptcp_token_get_sock() and requiring msk->token !=3D 0
in mptcp_userspace_pm_lock_sock() would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D9
