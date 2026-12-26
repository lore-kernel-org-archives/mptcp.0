Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248292;
	b=1uGSd5e5OgGSylKlr9BXJ1beFhNqyJcAT7oVslkIyZEjGTEGbnwPqPy/VLvtcc1b7Q2R
	 P4a1s6Cp9W//3uP9mgdEengy9EYDVOGZYCcxZOPWd5eVtZrettKByYDvzOVyUrfLwdfwP
	 +/rMrkyO1onq1cfnN2pFAZmk6fh5dK/Vu3B5sKKVR6wJxGojV3O8K0YPeTNcsOYnHdwwJ
	 RnrwEOAhanDpzrC+fB8k2IC258oxSop4nTnke5fIOs5PPOA7ImKNFxefo7d9K3xHFFf0b
	 DcJLGwMD03xVlodcBz0qtubeI+TTFLhg+pKstnWA434NvEJL2QhshR6X8b5wQ2BgzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jfLvdqt3Xl20nwqyqLYBEHsMciBLV3tgUSmudzAijvg=;
	b=iXHR6A6KxfBFIIa84zl2aifPaLMCHDcrvQgqK7Tmlwp4oMNUC4FyKu4U+DGRNySvwe61
	 5SmTHUtDSnZnDWaF6gYd0eQ4uKN43NA1ltNwCClRDCPDHq4aiXg4diRcHlK+WR68KZ+ML
	 Vnd4dD1agCgOn6ErRhPdaGqH1CrWQq0xyaFjzS4o3x6cKUiNHdwbYYolDYdxqk3Jiztu+
	 lGxDN2H1yO2AEKNzA8I2dNu/5O7CEOtZ8dHvSMKNBLFq0mFFboUO7k0PVf+QBnuowbs5O
	 K12urJLzQW2BtVa8jtJh2n51paoP46nVQExZl2cf7ei8eYnyDWnyRVFAwz9dSSfUZqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XYB/sKbF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92303606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYB/sKbF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA671F000D9;
	Sat, 26 Dec 2026 01:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798248292;
	bh=jfLvdqt3Xl20nwqyqLYBEHsMciBLV3tgUSmudzAijvg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=XYB/sKbFKiesaNaSCZ4aLKIsShZB47lcP8TxvikPtEpBGTBldwbXeQdcmVF45w1Bv
	 xaZB9WMzcjMbAn7VOaDclahWg4h9tDvkUK46DGbh9g6lzZgEajFPqGoNaAq6OTR2z2
	 YXQH8fotXZJp25vbDihzhcn5Izme63gMAqIHa83pLo4r4uPJiT5zLQjYUGABhhrDfp
	 LrV+h8rhJ3KNIUZFuhngnrt500hVDbMH+VcWujqRoVC+kjV/S9m1KVc81YTgapX14y
	 YbYBy12msPXyX2nQbpE65vzioQ0mDAFfEGsnvg2SwSIKkp+2K0IXaBGWGl3lPKYITq
	 F6WpuFD5gWjpw==
Message-ID: <sashiko-outbox-288585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next] mptcp: apply cgroup sock_create settings to
 the first subflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>, mptcp@lists.linux.dev
In-Reply-To: <20261226011200.12888-1-dennylin0707@gmail.com>
References: <20261226011200.12888-1-dennylin0707@gmail.com>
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
Date: Sat, 26 Dec 2026 01:24:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: mptcp_subflow_create_socket() misses cgroup
  bpf_setsockopt() options
- [Low] mptcp: unannotated sk_priority read in
  mptcp_subflow_create_socket()
--

commit 81f3382a117a134e3d2eb3304cfe4ecb16b63676
Author: Hungyu Lin <dennylin0707@gmail.com>

mptcp: apply cgroup sock_create settings to the first subflow

This commit copies sk_bound_dev_if, sk_priority, and sk_mark from the
parent MPTCP socket to newly created subflow sockets in
mptcp_subflow_create_socket().

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..170e5519bcc6f 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1907,6 +1907,10 @@ int mptcp_subflow_create_socket(struct sock *sk, u=
nsigned short family,
>  	/* the newly created socket has to be in the same cgroup as its parent =
*/
>  	mptcp_attach_cgroup(sk, sf->sk);
> =20
> +	sf->sk->sk_bound_dev_if =3D sk->sk_bound_dev_if;
> +	sf->sk->sk_priority =3D sk->sk_priority;
> +	sf->sk->sk_mark =3D sk->sk_mark;

[Severity: Medium]
Does copying only these three fields miss socket options set via
bpf_setsockopt() from a BPF_CGROUP_INET_SOCK_CREATE program?

bpf_sock_create_setsockopt() applies options directly to sk without
incrementing msk->setsockopt_seq.  Because both setsockopt_seq values
remain 0, mptcp_sockopt_sync_locked() skips sync_socket_options(), so
cgroup-set options like IP_TOS or SO_KEEPALIVE never reach the subflow.

For IP_TOS, this also leaves the subflow in a split state:
__ip_sock_set_tos() sets both inet_sk(sk)->tos and sk->sk_priority, so
copying only sk_priority gives the subflow the derived priority while
packets still go out with TOS 0.

These three assignments also duplicate sync_socket_options(), which
already copies sk_bound_dev_if, sk_priority, and sk_mark.  Could
mptcp_subflow_create_socket() force sync_socket_options() instead so
cgroup sock_create options are synced through the existing path?

[Severity: Low]
Can the plain read of sk->sk_priority race with a concurrent
setsockopt(SOL_SOCKET, SO_PRIORITY) on sk?

mptcp_sol_socket_intval() calls sock_setsockopt() before taking
lock_sock(sk), and sk_setsockopt() updates sk->sk_priority locklessly
with WRITE_ONCE() in sock_set_priority():

CPU0                              CPU1
connect()
  lock_sock(sk)
  ...
  mptcp_subflow_create_socket()
                                  setsockopt(SOL_SOCKET, SO_PRIORITY)
                                    mptcp_sol_socket_intval()
                                      sock_setsockopt()
                                        sock_set_priority()
                                          WRITE_ONCE(sk->sk_priority, ...)
    sf->sk->sk_priority =3D sk->sk_priority  <-- data race

Using READ_ONCE(sk->sk_priority) avoids this KCSAN data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226011200.1288=
8-1-dennylin0707@gmail.com?part=3D1
