Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282434;
	b=ycYIIITVqZ1mvO0gP87bpvyfrlAzjcpIp8t0EM/ETyjq5znq3e0em6d0XXj60gP3Bphq
	 PJQv802saFMVs1y+XX4m3ZlYCvm9c2X5HGucagULBwx1BPurywIbMLIzTVuOV/T+Tgr+Z
	 0LslGEkGTpKTrICQvLkmMwwzaBSNc30/LwXB4Fql88rklLq6XS1ylS4OwVB9R5QrA1Orh
	 fh/r9Y4l9hRoEsajIwStrSp1F28MdxuLMoJuVGvYUFw01exbd/D1Et8T4F9xW3Hi6vWFr
	 mjz94xlq0OnzVps6bU72bXwiEzaIFRefAb2vqm+1uWX+Z3XznYIHiWQovoipvoo506A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282434;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FYrwJwyQDFpS/bax8dGzG4kHN9irpEw+UldzHLQoi8M=;
	b=Csxlb2HBMFvTPBbCG2eBFWYqYNd5uWbZ4XcZLamZniKIKhoLVrwlQPT2en30S/nBc1mW
	 IqVsg2V5lZkBSDKazlLzhWyRKX5tZw4/WkUVXXGDLWP8rG8GJThex57kaoYbajwDlsjXx
	 847DCqgcusY3F7j7qq2OIgZ0eQsdz8tLWQti5lUhvO3UZCoaGXUEQDMN6AHQig1OnkaFe
	 z8rV8UpM4aEBQg09RfqTMVW85RXzK3MzIQJk+7bIuBGI0aB9thaLk9K4BURul4AGTDhtK
	 eGKgDyC8lTmgPHvX8Q+GHNUANGm5FhlVMN7MmMvb6w6HUpI5VYjgz8PwqsJlZ55sgdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdrtTFnj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E46606A33F
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdrtTFnj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BEE01F00896;
	Thu,  3 Dec 2026 07:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796282434;
	bh=FYrwJwyQDFpS/bax8dGzG4kHN9irpEw+UldzHLQoi8M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cdrtTFnjU7sOanw6Rq0BF/+txN/QGBq/H9KrnD67AMABzPXqFEWs8zs4NCtVPN43y
	 owgQsSt8uzz4DIkRWaLYKsZ0KRmNgM4JJyYkE2GPBJtEfZAa8nMSYQsuerhk/fP+bl
	 e5i/BVG6AcbxRbHfV8nn2Wjj9o7gH94iVchawHwe++k6xsVwathDzoQ0zpBXVa8Ukh
	 tKeckvV6jxUns0Egnwi7Iedz04rtKY6ux+mC4IQQwEM41GwWw/VEh6mwKwMFg35z1v
	 6b5EA5BKoVQMhYu9rXGdmT4xZAPv2cAxqqs15yYUqPIFsEmCqfu8W5w6b1D0sxUSmn
	 zJ1tRWNArJQAQ==
Message-ID: <sashiko-outbox-247283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v10 2/4] selftests: mptcp: sockopt: check
 app_limited
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <7ecf3c9c0a9cb09839f7c17559edc8afa32466ac.1796281059.git.tanggeliang@kylinos.cn>
References: <cover.1796281059.git.tanggeliang@kylinos.cn>
 <7ecf3c9c0a9cb09839f7c17559edc8afa32466ac.1796281059.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 07:20:34 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: mptcp: commit message misstates app_limited subflow
  push behavior
- [Low] selftests: mptcp: tcpi_delivery_rate > 0 check flakes on 0-us
  loopback RTT
--

commit 042e6ce0b42dd2699eec6851a0abd9b2fc579482
Author: Geliang Tang <geliang@kernel.org>

selftests: mptcp: sockopt: check app_limited

This commit adds assertions in connect_one_server() to verify that
tcpi_delivery_rate_app_limited is 1 and tcpi_delivery_rate is positive
after a small data exchange when expect_all_features() is enabled.

> The preceding commit evaluates MPTCP-level
> conditions in mptcp_rate_check_app_limited(), stores the result in
> msk->app_limited, and calls tcp_rate_check_app_limited() on each
> scheduled subflow during push.

[Severity: Low]
Is this description of the preceding commit accurate?  In commit
"mptcp: track app-limited state in mptcp_sendmsg",
__subflow_push_pending() clears msk->app_limited right after calling
tcp_rate_check_app_limited(ssk), so it only runs on the first scheduled
subflow rather than each scheduled subflow.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/te=
sting/selftests/net/mptcp/mptcp_sockopt.c
> index b8158a1198eba..f5605c7f3b994 100644
> --- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
> +++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
> @@ -635,6 +635,13 @@ static void connect_one_server(int fd, int pipefd)
>  	do_getsockopts(&s, fd, total, total);
> =20
>  	assert(s.mptcpi_rcv_delta =3D=3D (uint64_t)total);
> +
> +	/* app-limited accounting only checked under EXPECT_ALL_FEATURES */
> +	if (expect_all_features()) {
> +		assert(s.tcp_info.tcpi_delivery_rate_app_limited =3D=3D 1);
> +		assert(s.tcp_info.tcpi_delivery_rate > 0);
> +	}

[Severity: Low]
Can assert(s.tcp_info.tcpi_delivery_rate > 0) flake over loopback when the
exchange finishes within a single microsecond tick?

SYN-ACK does not record a rate sample because tcp_connect() increments
tp->packets_out before tcp_rate_skb_sent(), leaving the SYN's
tx.delivered_mstamp at 0.  connect_one_server() then sends a single small
segment over loopback with no delay.

If both transmit and ACK processing read the same microsecond timestamp,
rs->interval_us is 0 while tcp_update_rtt_min() clamps tcp_min_rtt(tp) to
at least jiffies_to_usecs(1).  tcp_rate_gen() then drops the sole rate
sample, leaving tcpi_delivery_rate at 0 and aborting the test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796281059.gi=
t.tanggeliang@kylinos.cn?part=3D2
