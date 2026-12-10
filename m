Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873629;
	b=WyuOQUwuRwOBWa1nuPReBiEJuIlq1Ypm3XKuC/b8ydM5lmLCZMNRaXH6XxaaR744F7o2
	 GQ2YgNIjKYYPZEF3L174NvRIUQUHLIYTEEmkf2Vxa2m3i6dUFPWeCsxFOtlXtUKNGXJgs
	 W0UaQangi46cVLigmwe0Ubiea9rAomRVaBiRryZ+skYjQVesxp8BYwfuN82mbMSw42Wsw
	 OFxwScCMbsg8lGF9gywV1xJj9RhbRcG3UzYXR4Zr8iPIIYr9yFBexWUI5EVfiC7TK3n9u
	 EM3F6j+Rhc2WkJ/VyDPkYNr5zxb9JeCKF06/lPQx0DNVoOMMu4//d2V0IMlfSQK6UmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ip+xniDDY0mckuqD/AAhLKy9vT26Q7BkFsLAhCl+Zz8=;
	b=XyN2br5eEG94iYx/ai2mbmJioHhWPXsMIgQP3EY1mdKyGoeaNKCd3eQ0vchjGriLlbIm
	 nVtoQxCup218qPBlh7Jlsh9oOQ4b7WxSNl16kH6xsw1piS3FjCaq0a0ofbYIKq3QzARZd
	 wulXqBx70Ci9Kmhdrrk6xef2ZYXqNWC+tTIftXYgvlZVNf1XHjbo53lgUZ0NPmzdSjiZO
	 I58kAkfipj2/9vP1WJst1WAcJR9ZbH7z3Wc1CYSUnNEw3nwa7ZI0ocrZp3PTLI/vEL7a8
	 V2ugcvQTovoEQicGwd6bkTHuPAXsNXBJp54/Vz1I6Q509C8Md2N431RagZHgJDlokTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4vUhiX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DC0606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4vUhiX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 190401F0092B;
	Thu, 10 Dec 2026 03:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873629;
	bh=Ip+xniDDY0mckuqD/AAhLKy9vT26Q7BkFsLAhCl+Zz8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=F4vUhiX6hWyYE/DDwyr3qBIfHkUWeh4LkhqGFjgijGHlkDIuhYkfZ6FX8z5nX3TLU
	 GZzSC1dznPrTM3x3+3oO4wbpkDTrQPeDu15eMzqmNkX7hRVdDsdM4i3AjTpEN0Lhi8
	 L1q7/LGgRkPTe4a7+TgOvdea7fXjZ8CZ95Ou/2CJ4M/skhcEeIFpEJhKOgmHT4vOYl
	 xfBUecRmqEPnIBwyQE/C3WqkhPELrxHYqkjbbtgiJa5x2+GqHXc71h2tVKJMWuPPXE
	 +nnmHsd8/HHLml8woE3rh1pLONeQUSzPWLW6TTMH8EGjeGE6JaC8ut6Q6YVXlObio8
	 w/Zt/Av0qbtNA==
Message-ID: <sashiko-outbox-260083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v15 08/14] selftests: net: msg_zerocopy: add
 MPTCP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <b89d8bdc5cbe82c8515d06b6bbb88826670b2e3e.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
 <b89d8bdc5cbe82c8515d06b6bbb88826670b2e3e.1796872674.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 03:33:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/net: msg_zerocopy.sh hardcodes 4 instead of using
  ksft_skip
--

commit a3def13703ff3a54e74c823d4817e3014b621b39
Author: Geliang Tang <geliang@kernel.org>

selftests: net: msg_zerocopy: add MPTCP support

This commit adds MPTCP support and an MPTCP/SO_ZEROCOPY feature probe to
msg_zerocopy.c and runs the IPv4 and IPv6 MPTCP cases in msg_zerocopy.sh,
including an extra round with SG disabled on the veth pair.

> diff --git a/tools/testing/selftests/net/msg_zerocopy.sh b/tools/testing/=
selftests/net/msg_zerocopy.sh
> index 28178a38a4e7b..7ad9ae177b7b8 100755
> --- a/tools/testing/selftests/net/msg_zerocopy.sh
> +++ b/tools/testing/selftests/net/msg_zerocopy.sh
> @@ -32,13 +32,21 @@ if [[ "$#" -eq "0" ]]; then
>  	$0 4 udp -t 1 || ret=3D1
>  	$0 6 udp -t 1 || ret=3D1
> =20
> +	rc=3D0
> +	$0 4 mptcp -t 1 || rc=3D$?
> +	[[ "${rc}" =3D=3D "0" || "${rc}" =3D=3D "4" ]] || ret=3D1
> +
> +	rc=3D0
> +	$0 6 mptcp -t 1 || rc=3D$?
> +	[[ "${rc}" =3D=3D "0" || "${rc}" =3D=3D "4" ]] || ret=3D1

[Severity: Low]
Should msg_zerocopy.sh source lib.sh and use ksft_skip instead of hardcoding
4?

The commit message states that the script uses ksft_skip from lib.sh, but
lib.sh is never sourced and 4 is hardcoded here and in the MPTCP and
SO_ZEROCOPY probe checks below.  Sourcing lib.sh (which defines ksft_skip=
=3D4)
and using ${ksft_skip} would match the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796872674.gi=
t.tanggeliang@kylinos.cn?part=3D8
