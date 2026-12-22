Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953573;
	b=By0uF+7QnXxotQLANDnRAqpOjxwput64HZ5cJlEjAdJX+Ve3MsDzj0Ix7Sji2IFEP/ib
	 v/fUI4b5zHGzvsi1LhCnpDPJElmj6gPQfcDeUMgyi8uwNsubvr4NfX7bGvqJU4hnLeVF2
	 puDkktXnD9K3F+/he9pbaepZgyIJSLrosog7Xc4kqfuNjXSp6tsPZyP7n8IM+3/xEK4Za
	 znuP//+4JW7SQIggwofmk6PHWmVc0XIM6xFmQqr9+TM1zHf6jtCeA7p0y5/5MtbLujiai
	 fRGeQj568HC9qLmT5IYrNy30+HPR2dqABJPc2L57Og+wdu5R1tZril2fJGKDb3LCUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gMoSLOng2Esg813ebiNhl9f9+ZM7IYZMR7gwsbjqWxY=;
	b=CrTLkGwVzsSl/AZzCT9HshYN4Kz3qROMkqYaCyAN/OYtRQqGir6gdq+BptE4rbWPU/bE
	 AuNIKpzbTSm1zL5mKLvVee38CWaNbskIXCbqaDqj3SFXSzls268tP+gryFdCFRUaVTEoq
	 kAQD+Bm2mti8rmG+vzDmmU8HEPeRBKmnfoi9uAHEuAwTeph/Xc6gJFSlnPaAw79iyNG//
	 28HgeZNc58FEHiMUWrjMmG8gau4XBkv28Aky0GKSbYrmoRMqyK+/eNU1aO1o16H8P2HdM
	 YDpbodM/1XZFtqQvgqJ1fYvxZH5PN5SDihoWmGXsZuA5/x1O9XvoGtA3Y0J9+OpfFEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MDI/Zz75";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4AA606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDI/Zz75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7C11F000D9;
	Tue, 22 Dec 2026 15:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953572;
	bh=gMoSLOng2Esg813ebiNhl9f9+ZM7IYZMR7gwsbjqWxY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MDI/Zz75O7OUIP1i7NjlBfS3oEGewOtPSnWFSM28cNGjE6NbFdormOM2Xa227FYax
	 UO3mcm1qP/+nLCvzUrxTMlT/NoQHYA5O2RUk3SCAAQEE+5Ppchrm5bukqorazu2iXC
	 NPo0C8D2w/lxInH+Y+s8p+Mu6KUf2a782jSLjmWCRNLc+NaAxDxxY6N05s/EdAZie6
	 LLs+PpwIezzTXLSlwaEHjGz72EdMAThq+NTYgJMu5YXPA3lPaWkgpHSgXrEDU2oYjJ
	 XOApfg07s74/xl4ljgY8ZzE7ALpWvJWZ1+2xGsMhGcSS8XnryXIOQrR8EMAUn79c/B
	 IzmaZ+uc0t2NQ==
Message-ID: <sashiko-outbox-284534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v8 14/16] mptcp: pm: userspace:
 keep addr on subflow destroy
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-14-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
 <20261222-mptcp-pm-userspace-id0-case-v8-14-4fe2ae8655ec@kernel.org>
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
Date: Tue, 22 Dec 2026 15:32:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: passive subflow create can race and delete initial ID0
  entry
--

commit 51a623085ae65dbb213b19271fcb79d188363c45
Author: Geliang Tang <geliang@kernel.org>

mptcp: pm: userspace: keep addr on subflow destroy

This commit stops removing local address entries when destroying a
subflow with the userspace PM, drops the initial ID0 exception from
mptcp_userspace_pm_delete_local_addr(), and rejects subflow creation
before the connection is fully established.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 605682b1a2236..8a46b1698b3a8 100644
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
> =20
> @@ -413,22 +405,28 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff =
*skb, struct genl_info *info)
>  	if (!entry.addr.id)
>  		entry.addr.port =3D 0;
> =20
> +	lock_sock(sk);
> +
> +	/* Too early: the entry could be the one of the initial subflow */
> +	if (!mptcp_is_fully_established(sk)) {
> +		err =3D -ENOTCONN;
> +		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
> +		goto release_sock;
> +	}
> +
>  	err =3D mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
>  						       &is_new);

[Severity: Medium]
Can a passive connection still lose its initial ID0 entry if
mptcp_pm_nl_subflow_create_doit() races with subflow_syn_recv_sock()?

On passive connections, subflow_syn_recv_sock() calls
mptcp_sk_clone_init() before mptcp_pm_new_connection().  With
OPTION_MPTCP_MPC_ACK, mptcp_sk_clone_init() exposes the token, marks the
socket fully established, and unlocks it while nsk->sk_socket is NULL.

mptcp_pm_userspace_created() then runs without holding the socket lock:

CPU0 (softirq)                    CPU1 (netlink)
subflow_syn_recv_sock()
  mptcp_sk_clone_init()
    mptcp_token_accept()
    __mptcp_subflow_fully_established()
    bh_unlock_sock(nsk)
                                  mptcp_pm_nl_subflow_create_doit()
                                    lock_sock(sk)
                                    mptcp_is_fully_established()
                                    mptcp_userspace_pm_append_new_local_add=
r()
  mptcp_pm_new_connection()
    mptcp_pm_userspace_created()
      ID0 already present, returns
                                    __mptcp_subflow_connect() -> -EINVAL
                                    mptcp_userspace_pm_delete_local_addr()
                                      <-- removes ID0 entry

Because mptcp_subflow_create_socket() returns -EINVAL when sk->sk_socket
is NULL, the is_new rollback deletes the ID0 entry after
mptcp_pm_userspace_created() skipped adding its own.

The connection then permanently loses its initial ID0 entry, causing
later MPTCP_PM_CMD_REMOVE or MPTCP_PM_CMD_GET_ADDR calls for ID 0 to
fail with -EINVAL.  Creating the initial ID0 entry before
mptcp_token_accept() exposes the socket would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-pm-u=
serspace-id0-case-v8-0-4fe2ae8655ec@kernel.org?part=3D14
