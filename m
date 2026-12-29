Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581033;
	b=Gv40qwN472qjkofTss73kV1Dh2Giy+rZc+VmpK9HxBAXzAmYbS0UrYIAgfZyDA78/ZtI
	 Cs1bMoXAcXbD2CUGaxkMsMa6qblJpvvYeFajc3SIw2f7+acNtwfye2e2b1CwFXG+jTCmo
	 Esigb+ERFBRurWOcV/izlqtXbT08EzZsKsGrNA822wIUN7jgn1uzGn9iRShTeLEGk045Z
	 2QD/WBI3S7YvP59+DIQlPmcPA82U5VA4RrPB78AO39ILZvq8WrjZK4ZAKt2cEMnvoNOLY
	 +CGyzOGQubU+RUFjERkDeU9EfrcV1wFkYxMHCbujRSbi/2XeUxHXjOYsgy8nUr89PWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vzenLShEhNCRG5mhKwMJQMNAjVai66mD7D7zZVehIcE=;
	b=CtN2mQKPHT+JObXSqs5AwP8G+EJ/6LqX/r72GkVKFGhpVGEDlFEB/VDyd9GBUyaCNAt2
	 I7zMJJL2iVbQrWO0OOK4KBcwfFSW2z2bMAN9wNdfKkp72M/YivYspH26sXL0vsR4qFOnX
	 K2Cf8MqfQsu3MuhK7+ZJ/5XFdmxJfRFG+ENwJu2FAqgrMMJxr4B7yzw+6fi8vOe74i9Eo
	 a984l7he/hUw9zgjYPNWIHOeQme9S+crMnJ1I6mFGotygLQZkDvLOsDeRlBwGlxyoOsdb
	 g36u026qL77JXt8fm197S7LNQ8oMf2iv2Vh+kC+HSrkqMAy1zkHQmoVlfzJgMghCIxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7WsAANN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E41F606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 21:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7WsAANN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE111F000D9;
	Tue, 29 Dec 2026 21:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581033;
	bh=vzenLShEhNCRG5mhKwMJQMNAjVai66mD7D7zZVehIcE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=B7WsAANNqRQLCMlktqz8ayVNvvzwgSKZ2O7kbLecnlK/o/mlCtPoJxeIkwaL4cLRt
	 rvWnEOW+yPltxtUr0g1zmhw44Kv55SO5sOP6QkEgIdI5tVQmucH7aWVR6oGnZ8APk7
	 9eu6o5NkSZE3CCTbLxBIGl7smLFn1Dvwg4ATO0zo7G2a9Cas/Q2kJ9ajfq4r6NhXGM
	 EY/hzUpSPDnFCIC4K7i535uD/l50NcaX6w2WOgW4nxdd6D9R7UjsjhNz8vLCx3lhZI
	 d9AhbNT2T6eoCn3yrzehl80mhnDPgRKF1lctFAQWzep4HHEPEXynQGxc02sQz5PKMq
	 rCWk01ZHSAsHA==
Message-ID: <sashiko-outbox-292114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v2] mptcp: apply cgroup sock_create settings
 to the first subflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>, mptcp@lists.linux.dev
In-Reply-To: <20261229213901.15625-1-dennylin0707@gmail.com>
References: <20261229213901.15625-1-dennylin0707@gmail.com>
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
Date: Tue, 29 Dec 2026 21:50:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: data race reading sk_bound_dev_if and sk_mark in subflow
  creation
--

commit 95c3728a54c780a6fb5d702d8afe4223260d5c5e
Author: Hungyu Lin <dennylin0707@gmail.com>

mptcp: apply cgroup sock_create settings to the first subflow

This commit copies sk_bound_dev_if, sk_priority, and sk_mark from the parent
MPTCP socket to newly created subflow sockets in
mptcp_subflow_create_socket(), so settings applied by
BPF_CGROUP_INET_SOCK_CREATE programs take effect on the first subflow.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..489b8369ae2f8 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1907,6 +1907,11 @@ int mptcp_subflow_create_socket(struct sock *sk, u=
nsigned short family,
>  	/* the newly created socket has to be in the same cgroup as its parent =
*/
>  	mptcp_attach_cgroup(sk, sf->sk);
> =20
> +	/* cgroup sock_create progs set them without updating setsockopt_seq */
> +	sf->sk->sk_bound_dev_if =3D sk->sk_bound_dev_if;
> +	sf->sk->sk_priority =3D READ_ONCE(sk->sk_priority);
> +	sf->sk->sk_mark =3D sk->sk_mark;

[Severity: Low]
Should sk->sk_bound_dev_if and sk->sk_mark also use READ_ONCE() here to avo=
id
a data race with BPF_CGROUP_INET_SOCK_RELEASE?

inet_release() runs BPF_CGROUP_RUN_PROG_INET_SOCK_RELEASE(sk) without
lock_sock(sk) before mptcp_close() clears sk->sk_socket or cancels msk->wor=
k.
__sock_filter_check_attach_type() allows release programs to write
bound_dev_if and mark directly, racing with concurrent subflow creation:

CPU0                              CPU1
inet_release()
  BPF_CGROUP_RUN_PROG_INET_SOCK_RELEASE(sk)
    sk->sk_mark =3D ...
                                  mptcp_worker()
                                    ...
                                      mptcp_subflow_create_socket()
                                        sf->sk->sk_mark =3D sk->sk_mark;
                                          <-- data race

This triggers a KCSAN data race and can load a torn or stale 32-bit value,
with sf->sk->sk_mark retained on the new subflow.  Wrapping both reads in
READ_ONCE() would match sk->sk_priority.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229213901.1562=
5-1-dennylin0707@gmail.com?part=3D1
