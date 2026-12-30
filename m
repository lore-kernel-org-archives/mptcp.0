Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622978;
	b=NEAeDe3X783ZyI/4XTCX2Te0vWy2N4+B5G8PweVnmBubxmWmLpl+UELn4lolgcXWapb6
	 8BYcZBfScEcS2M7qqXL9/VjbG7W0f4qJh7yzr3MxlUXBKY08b43E58p71IAlzAZdOQoiS
	 g0HFLzCo6fOdwD6TEHCwCsVpbuI/QyC3sVa8fwgAaNrittiDWVHKPWjeGOtvmFP1JuRWC
	 3yEn8fgjaua5YF7QsLB0p6hBOIJ/6o8resaLZafebndPGUbk1Q1xwhD+p96oiby6UO5Uq
	 4sKemEutQVOawJ6EqkaESgF+9cKmNyZ3iJBsQcjXmaofsiPP32K/EhOWtUO47jErqBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hNbVx9z0FvjklND1fGu87gPNIkzx6qIzag+obGvFO/c=;
	b=imDXBg1CaDrp02GtbRcuaUJ4u+F94nAzTbyYhgBLPE84SHQ1GOYOHu5teqk34tXsieGJ
	 BvtESWWHEuOhtNicfgwt4nH1EaN7SDTpmzdGkCor1uUxhFZwzoLP6MGDzdII33X3GuA7U
	 Foex+11AbXKyWZKHAOc3DNIxwqdJxd2jftf02VyYfKAlt3NY4GJhA9yCp9Ea6fmZhWpLn
	 zYxTh0hOKUI8woggE/Mwn+PObeBOVQyfNk90jltYYDU4cxKPcK0oRNU6wd1Z229y5UyMX
	 yD0VXv/IypoFVt9wrMQrp0Lis87hcyBSmjtHc8oP9Ek6ZgSsXJ/gIzmyy9icdMIVV5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzHWwLBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF513606A689
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzHWwLBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828261F000DA;
	Wed, 30 Dec 2026 09:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622978;
	bh=hNbVx9z0FvjklND1fGu87gPNIkzx6qIzag+obGvFO/c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DzHWwLBOgfYiXToLpwo6pubmpNgd9IAsTKNpSWMDdbiR128gSYovfgbe8JbnwkeoO
	 YgGkZHCkOSqwocK9H6ZoGz+0/AQiw2wDoIzmNC4gztcPquL0fxcnjf31fI2flJEK4t
	 EEi9E8H4jXSI4mwirfykS8YWF7ZV7yD8BanjQQ3FO3+ebYCFC/mdMOFZtYNOXMoPma
	 37V/VP2DmTJ+Q6qYaHSBJp2zuTFGdHZWuGPNVVJWOF94Te8wNzPtznufrFUL0Cdmfb
	 hd4Jk/tquYfTxkUYCeYVHz+tFd6hgYOTDYpg19hh1sl1H0tGCRALS/p2MDQPFEqM8E
	 behMahpabHWuw==
Message-ID: <sashiko-outbox-292604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v2 2/8] mptcp: don't drop small skbs in the
 backlog
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-2-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
 <20261230-mptcp-rcv-small-skbs-v2-2-13c35b87e269@kernel.org>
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
Date: Wed, 30 Dec 2026 09:29:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mptcp: data race on sk_userlocks in mptcp_max_rcvbuf()
- [Low] mptcp: data race on sk_memcg during accept() in
  mptcp_max_rcvbuf()
--

commit 4bddfd188ef35a29726e60a1accccd3308676d40
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: don't drop small skbs in the backlog

This commit extracts mptcp_max_rcvbuf() from mptcp_clamp_window() and uses
it in __mptcp_add_backlog() so incoming small skbs are not dropped from the
backlog while sk_rcvbuf could still grow up to tcp_rmem[2].

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index bc24c6354e2b3..8423cebd9844c 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -297,16 +297,24 @@ static bool mptcp_can_ingest(const struct sock *sk)
>  	       __mptcp_check_fallback(mptcp_sk(sk));
>  }
> =20
> +static int mptcp_max_rcvbuf(const struct sock *sk)
> +{
> +	int rcvbuf =3D READ_ONCE(sk->sk_rcvbuf);
> +
> +	if (READ_ONCE(sk->sk_userlocks) & SOCK_RCVBUF_LOCK ||

[Severity: Low]
Can READ_ONCE(sk->sk_userlocks) race with unmarked writes to
sk->sk_userlocks in net/core/sock.c?

__mptcp_add_backlog() calls mptcp_max_rcvbuf() under mptcp_data_lock(sk)
while sock_owned_by_user(sk) is true.  Concurrently, a thread holding
lock_sock(sk) for setsockopt(SO_RCVBUF) updates sk->sk_userlocks without
WRITE_ONCE():

CPU0                                    CPU1
setsockopt(SO_RCVBUF)
  lock_sock(sk)
  ...
  __sock_set_rcvbuf()
    sk->sk_userlocks |=3D
      SOCK_RCVBUF_LOCK
                                        mptcp_data_ready()
                                          mptcp_data_lock(sk)
                                          ...
                                          __mptcp_add_backlog()
                                            mptcp_max_rcvbuf()
                                              READ_ONCE(sk->sk_userlocks)
                                                <-- data race

This triggers a KCSAN data race report.  Annotating the writers in
__sock_set_rcvbuf() and sk_setsockopt() with WRITE_ONCE() would resolve it.

> +	    tcp_under_memory_pressure(sk) ||

[Severity: Low]
Can tcp_under_memory_pressure() race with mem_cgroup_sk_alloc() on
sk->sk_memcg during accept()?

For a passive connection, the initial subflow is already attached before
mptcp_stream_accept() takes lock_sock(newsk) and calls __inet_accept().
If incoming small skbs push the backlog past limit while
mem_cgroup_sk_alloc() is assigning newsk->sk_memcg, __mptcp_add_backlog()
can call tcp_under_memory_pressure() concurrently:

CPU0                                    CPU1
mptcp_stream_accept()
  lock_sock(newsk)
  __inet_accept()
    mem_cgroup_sk_alloc()
      newsk->sk_memcg =3D memcg
                                        mptcp_data_ready()
                                          mptcp_data_lock(newsk)
                                          ...
                                          __mptcp_add_backlog()
                                            mptcp_max_rcvbuf()
                                              tcp_under_memory_pressure()
                                                mem_cgroup_from_sk()
                                                  <-- data race

Both the store in mem_cgroup_sk_alloc() and the loads in
mem_cgroup_from_sk() are unmarked, causing a KCSAN data race on a pointer
that mem_cgroup_sk_under_memory_pressure() immediately dereferences.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-rcv-=
small-skbs-v2-0-13c35b87e269@kernel.org?part=3D2
