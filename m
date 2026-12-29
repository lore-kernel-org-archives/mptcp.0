Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547651;
	b=CvlniWkwzG54OZtFStfoUbtZzcwUMrPtyC8iTxYD9wf6q53fRsYlsIKrh1Y/SqShxVn8
	 K4iwi/aJRzMY2l9DFZ8qjAGVAtcNKkxGr3durevRzeZlnzZqkgBvN9mveHVJMAPwzT1/d
	 j1LgPHV1UKxEbXDRhkwbHJxDJ2bVrWG+q5xrT99zMUxej/xe2Hsoc6ioKo3jMwlBHl+Nv
	 k0Sgt39fhR+tMdQvQUs6y/6QKD6YUGhuBGefTJlkv3qNnk5GNZCMUm/OrUT6PcZzfLo7X
	 Lb27rru4/T23329pLdkQ4xxnifZ9kLiU8DnS0/j0SqwWrBBlznvWXTQAw0Q8jqAmAqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NbhUmsJ7wD1HZJs4VQjZAgqFfsOjfzMk+1aRyg00FwM=;
	b=FFG/gc0B+5N5+oY/lwVb4eoZSaAxLyw5N9Le4B98pvmVwa9UJFMXDS5v56o1N/nBY5+3
	 KcI/E6HsrwiEDTmgCzRFNajLPO+JoDkY0oZsPhaRqvkvYgW6kjsdu5bGNoF42Lj9/iYNc
	 Ur3gWOunJ25xbw9BLIlIwGhhaF2xKva5vnosOkO8z87dz/HNyf4FJ8fQpOWP4okrnepe0
	 OPbpG8OppLiOA2vtNssPoaNJZ5iCj/Q8N3vxkQ0gzHgdnJxC14dcHFiFDAoQGFIEZTxDu
	 zvthkzZSHY7N7zemldhfyBrmufMH+chD51zmXFi/x3beGhFERskwY60MZKNY3iczDdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IBg8ap/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDE9606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBg8ap/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD631F000D9;
	Tue, 29 Dec 2026 12:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547650;
	bh=NbhUmsJ7wD1HZJs4VQjZAgqFfsOjfzMk+1aRyg00FwM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=IBg8ap/O/7oS+5bdgHVNDOHMAYlUtOb02RVqeLNb+8hmvpHtw038Uqkzz691yEKSP
	 ZeFDVOst0Qx38P2d9nRk+0vEVZicIONZ6NAk9L8o2odN68HVY02V3lAcoq6O0uiN3c
	 8qosdnFdH7p/eCfssKJujyvkyrCmJT7adUg+hw0ICgkq46OtGFieqcnqv+L/b+JXFy
	 jVNUjCWbvL+4Wq8AfX1q+DHPA9abn6egeX3O00Ve27Z4ICKPQ0e7rzhfHFCqh8EUBI
	 LQzxWk1TyHJ+X+21Mh+9+H0qvQOhQ2JMKuZYHNVpFmPTuV9QX1V4w1ZV88xTXS4LDe
	 xMrb76c19ufXw==
Message-ID: <sashiko-outbox-291519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v8 9/9] mptcp: pm: kernel: no cmd after a
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-9-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
 <20261229-mptcp-reset-mpj-early-v8-9-97918e12732b@kernel.org>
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
Date: Tue, 29 Dec 2026 12:34:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: missing post-lock PM type check in
  mptcp_pm_nl_lock_sock()
--

commit 8a9321dcc7b8c19cbc968417731649c69a51f55c
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: no cmd after a disconnect

This commit adds a mptcp_pm_nl_lock_sock() helper and uses it across the
in-kernel PM netlink loops so that commands are not applied to a new
connection after a concurrent disconnect and reconnect.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 2cb3eb16c6222..54d05470e018a 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1002,6 +1002,23 @@ static bool mptcp_pm_kernel_get_priority(struct mp=
tcp_sock *msk,
>  	return backup;
>  }
> =20
> +/* Only if not disconnected in the meantime: not for the next connection=
 */
> +static bool mptcp_pm_nl_lock_sock(struct mptcp_sock *msk)
> +{
> +	struct sock *sk =3D (struct sock *)msk;
> +	u32 token =3D READ_ONCE(msk->token);
> +
> +	if (!READ_ONCE(msk->fully_established) || !mptcp_pm_is_kernel(msk))
> +		return false;
> +
> +	lock_sock(sk);
> +	if (token && token =3D=3D msk->token && READ_ONCE(msk->fully_establishe=
d))
> +		return true;
> +
> +	release_sock(sk);
> +	return false;
> +}

[Severity: Medium]
Can mptcp_pm_nl_lock_sock() still return true for a non-kernel PM socket
because mptcp_pm_is_kernel(msk) is not re-checked after lock_sock(sk)?

Before lock_sock(sk), there is no barrier ordering READ_ONCE(msk->token)
before the lockless reads of msk->fully_established and msk->pm.pm_type.
On a weakly ordered CPU, if the netns PM sysctl was changed to a userspace
or BPF PM, the loads can reorder across a concurrent disconnect and
reconnect:

CPU0                               CPU1
----                               ----
mptcp_pm_nl_lock_sock()
  [reordered] fully_established -> true
  [reordered] mptcp_pm_is_kernel() -> true
                                   mptcp_disconnect()
                                     mptcp_destroy_common() (token =3D 0)
                                     mptcp_pm_data_reset() (non-kernel PM)
                                   mptcp_connect() (token =3D T2)
                                   ... -> fully_established =3D true
  token =3D READ_ONCE(msk->token) -> T2
  lock_sock(sk)
  token =3D=3D msk->token              <-- passes on non-kernel PM socket

The caller then runs in-kernel PM logic on a non-kernel PM socket whose
id_avail_bitmap was never initialized by mptcp_pm_kernel_init().  This can
corrupt PM counters and trigger WARN_ON_ONCE(msk->pm.local_addr_used =3D=3D=
 0)
in __mark_subflow_endp_available().

Re-checking mptcp_pm_is_kernel(msk) under lock_sock(sk) prevents running
in-kernel PM operations on a non-kernel PM socket.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mptcp-rese=
t-mpj-early-v8-0-97918e12732b@kernel.org?part=3D9
