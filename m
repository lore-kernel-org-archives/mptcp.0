Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546825;
	b=uWlVI3HpoZawirBgBBDeR+AQFNf5oEUkExVjFwyCNak2MRhpUqBbMpa1wyyfdBjx6KnP
	 MvYpIU/TS3/MZcI+GLrpZ7+anpsO+Txefr7ZxNBWLv2or5V7/DOLPdcaG+IWaBx7TgmkJ
	 q18dqjrBnEWTZh1zAqegTFnw3juTX497QxD7zLI/9LDGuP8IB6N7yWHRIRJB2CNquZjvb
	 nAC5y2vA6Yt5A/sqYItrQcsCx7kfMXPjSY/+mC4Y5Kr7FJCXlaZXTM0EmSd/gsKevpGO1
	 cEVGERW1o+Dmf0OhshH3mubUo9cPoylUoG+69u3pD67b10lUYUrKtOa5MTq7HEuEGyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bBHqh2su1NrvXEHPqWFC1WMMtGk8E2kSsjwE57AHw2U=;
	b=PcMitztY3AmuyOS3BO/TMqVJduyjfQWK1gacVtEn05W34KcO22d+Owqr7DUvP4dwLdDk
	 thCMNIHPb7Nx1QY4cM24LgDHEKY+4SwqvCqkJjfLQuhQ8deckLkuc3yeMBGu7fiVf/iQi
	 TrLIi8JLAfRzAC21wfK+na5Wr2kKaxtQvXlxonMUO5DyOfTdryE8YgIk2pUwsylzvMJ7B
	 PhiHpZYRAVZPlqiDJKuSnw7HR96ztEsiSuq7Z8IvtlE0rDMXFFXEpNjTvMq5An/acCXp0
	 dfBMMlOIrQCenjGyRmx4KcrthH+AOyK6Km2fSLjfpao9xonZ/8z8EN94ji2v/nvyPDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTkXwv2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA37606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTkXwv2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3421F000DC;
	Tue, 29 Dec 2026 12:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546825;
	bh=bBHqh2su1NrvXEHPqWFC1WMMtGk8E2kSsjwE57AHw2U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cTkXwv2WL7pcjHNjzoz00HH7jKdIr6lpK7cbEzcTPWY5iztoaVKiAJ4fHBUOPa4E7
	 YLGe4uKhzjfIVX6dQOVdxxIigxh0ZuYdNlnJq/zo1LrP6Keo29r0FSZBMEWtEy6lh1
	 a7IWMU58zKKsaFSPHbydyvsFjfK3B2rkaOm1t2E6H7r3dWR7TNKbFaf+1eBMEgO50y
	 4Qn+LjWydpKvLjdC9QYdh2QyUMjRKymlvmCpbzKOkCoFo9dwOu6Rof4hbHZLLxO4A9
	 8rNhxrHT5mOPcOdgRp7GyZ4oTkjbezHGu00SoLxTP4TacjhGwBsUvALxsPr7MNeSX7
	 xEfX7NYwLPVRQ==
Message-ID: <sashiko-outbox-291499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v10 09/19] mptcp: pm: userspace: no
 cmd after a disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-9-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
 <20261229-mptcp-pm-userspace-id0-case-v10-9-446ff86ebfbd@kernel.org>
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
Date: Tue, 29 Dec 2026 12:20:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: token 0 bypasses disconnect check in
  mptcp_userspace_pm_lock_sock()
--

commit de102916c8f42c80abbda22271add7744397c7cd
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: no cmd after a disconnect

This commit adds mptcp_userspace_pm_lock_sock() to acquire the socket lock
and verify that msk->token still matches the netlink request token, so
userspace PM commands are not applied to a new connection after a
disconnect.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 198d6bddf8ba7..edc68371edf83 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -224,6 +224,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_soc=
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
> +

[Severity: Medium]
Can passing token 0 bypass the disconnect check in
mptcp_userspace_pm_lock_sock()?

mptcp_token_get_sock() does not reject token 0 in this tree, and
mptcp_token_destroy() zeroes msk->token while sk_refcnt is still positive:

CPU0                              CPU1
----                              ----
                                  mptcp_pm_nl_announce_doit()
                                    mptcp_token_get_sock(net, 0)
                                      rcu_read_lock()
                                      visits msk in token_hash[0]
mptcp_disconnect()
  lock_sock(sk)
  mptcp_token_destroy(msk)
    __sk_nulls_del_node_init_rcu()
    WRITE_ONCE(msk->token, 0)
                                      READ_ONCE(msk->token) =3D=3D 0
                                      refcount_inc_not_zero_acquire()
                                    mptcp_pm_is_userspace(msk) =3D=3D true
  mptcp_pm_destroy(msk)
  mptcp_pm_data_reset(msk)
    clears MPTCP_PM_DESTROYING
    reloads pm->pm_type
  release_sock(sk)
                                    mptcp_userspace_pm_lock_sock()
                                      lock_sock(sk)
                                      0 =3D=3D msk->token  <-- bypasses che=
ck

Once mptcp_pm_data_reset() clears MPTCP_PM_DESTROYING, a bypassed announce
command populates userspace_pm_local_addr_list and anno_list, arms the
retransmit timer, and sets MPTCP_ADD_ADDR_SIGNAL on the disconnected socket,
carrying that state into the next connection.

If net.mptcp.path_manager switched to the kernel PM before disconnect,
mptcp_pm_data_reset() updates pm->pm_type and a later kernel PM announcement
of the same address hits WARN_ON_ONCE(mptcp_pm_is_kernel(msk)) in
mptcp_pm_announced_alloc().

The patch notes mention rejecting token 0 in mptcp_token_get_sock() in
another series, but that change is not present in this tree.  Checking that
the token is non-zero in mptcp_userspace_pm_lock_sock() (or
mptcp_userspace_pm_get_sock()) would make this fix self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mptcp-pm-u=
serspace-id0-case-v10-0-446ff86ebfbd@kernel.org?part=3D9
