Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112080;
	b=uG9/V6yMNZZD9rR0sNcZ1N5E4dRsDK8VWbmM0AzZ5C+4y1N4Mi5aIzn6ZsFcQIEmvrvn
	 5Cob4dZpvvFkG9adgK4TYyTHzrbhOI1qBf3JccBO7v5do6oDI6FOTn8W5XsLd9blKqx3s
	 aNla9OjxzSJr65eGCWLZHhliMJcuVas/UtgXa8F2RPSKxUEtV+C9K8eG8nAjSHctuhe3X
	 Ef9/SAg8wsLhq2qb4w4cqXi+p2s1RJBGYO1DepQX/y59RDRjdbuxWCwOKFMBOLBc/WLxF
	 Kgo1TbfF614ID83MA9LD7HmZv8pOFviAKJ2DGIIVSGIe+GDScZE/uWt5LtX8Jd2vFuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PtGbzJ/a2qXCDLZ3fYlVm8BUiUuQET+0GPgGlMkrD2w=;
	b=r0mY8c7yAEUgVRmnHH1LKL/ewHv7ZqjvdKRUXvPNEyKRiZ52vU8FN1pgDPqO1umFPY/Y
	 lZ5DuEM2BGbRaAQqD35kqCldQOB0lHCfTd1BQQDclU5Jb7h8vOyzIu93FHuRet/yYw/Ap
	 N5kR2dlfLT0WaCkH9tJV0xhL7yyhpyGQy8dJ+OIB08kPt1NabqzipKLNjbXO2VAoGRXgy
	 tK8zjjxI5XYPeUkOn7DQ1GElVITHQIhaiN/A/fJONn+cq5FRR/BwFRlJDIkD2CcIEcOrT
	 Rj7m5JCti8FtO4LvHFR3BHqzb1wOQWtJrYiUmp2xejn9vNBGookVS9P8bSFDoa4CZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUeWzJ2s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C2606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUeWzJ2s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9DF81F000D9;
	Thu, 24 Dec 2026 11:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112079;
	bh=PtGbzJ/a2qXCDLZ3fYlVm8BUiUuQET+0GPgGlMkrD2w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BUeWzJ2sXyJw/7t1IfrZTFEqEu+UGcTd9eZACOuAxWpKIAg/w7EVryzA253FSTapc
	 mwgKfYpyuRq2CUbwqXOMPX6BPkKu/e5EInOKXVvRh0aREWbXIBzFxdYbJU7VVVgu6c
	 w8D52uVjloxYevkVmMavSs4+S0T4zJfpBUgb7rOaZrGzKHdn07te2dzHmBG/ZbWzWX
	 967xz7p4KD5jOSfoYDPoCUvnurV6i4wwMjLCAX/Ze6Fydev/tB+J6DoCOsTNy2X/yl
	 TCbDGHBYTuYu4BfZJdc29QvJbEPAvth0swVRSwMSFq23TkT/YZHQUO0fidm7DBf/oe
	 WU0leMbzgUMow==
Message-ID: <sashiko-outbox-287248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v9 17/19] mptcp: pm: userspace:
 keep addr on subflow destroy
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-17-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-17-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:34:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: passive subflow create races with
  mptcp_pm_userspace_add_id0()
--

commit 22a0c95413a8bd8a2c4fb3e0d686653c74bb47a8
Author: Geliang Tang <geliang@kernel.org>

mptcp: pm: userspace: keep addr on subflow destroy

This commit stops removing local address entries when destroying a
subflow with the userspace path manager, keeping them until an explicit
remove command, and rejects subflow creation before the connection is
fully established.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index b54593d0f1935..ce10750c8aff0 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -449,6 +441,13 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *=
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
>  	if (err < 0) {

[Severity: Low]
Can a passive connection still lose its initial ID0 entry if
MPTCP_PM_CMD_SUBFLOW_CREATE races with subflow_syn_recv_sock()?

In mptcp_sk_clone_init(), the passive socket is published in the token
hash, marked fully_established, and unlocked before
subflow_syn_recv_sock() calls mptcp_pm_new_connection().  If a netlink
command arrives in that window with the server token and id 0,
mptcp_is_fully_established() already returns true:

CPU0                            CPU1
subflow_syn_recv_sock()
  mptcp_sk_clone_init()
    mptcp_token_accept()
    __mptcp_subflow_fully_established()
    bh_unlock_sock(nsk)
                                mptcp_pm_nl_subflow_create_doit()
                                  mptcp_is_fully_established()
                                  mptcp_userspace_pm_append_new_local_addr()
  mptcp_pm_new_connection()
    mptcp_pm_userspace_add_id0()
      mptcp_userspace_pm_append_new_local_addr()  <-- ID0 exists, skips
                                  __mptcp_subflow_connect()
                                  mptcp_userspace_pm_delete_local_addr()
                                    <-- initial ID0 entry removed

Because the passive socket is not yet accepted, sk->sk_socket is NULL, so
__mptcp_subflow_connect() fails with -EINVAL in
mptcp_subflow_create_socket().  Without the is_init_id0() guard in
mptcp_userspace_pm_delete_local_addr(), the is_new rollback removes ID 0.

Once the initial ID0 entry is gone, later MPTCP_PM_CMD_REMOVE and
MPTCP_PM_CMD_GET_ADDR calls for ID 0 fail with -EINVAL, preventing
RM_ADDR for the initial address.

Checking !sk->sk_socket alongside !mptcp_is_fully_established(sk), or
adding the ID0 entry before mptcp_token_accept() in
mptcp_sk_clone_init(), would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D17
