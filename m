Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358890;
	b=1YwyelNRFGHjQq6qdKfuEk/rq/8bSXQMJB1TStTOhetLXKMJ1rW1w4UPL6CevOZVEiNr
	 iEvwN15NTWM8uhXkgSX/Pdl1z4CgdvG+oIYpA2qohotay9HGV395MmtF1X2224RzHcCu/
	 Aka59+gNrL52d1yjozsAFcobDT8EvnE22tksgEY9qEMLWIQEj7jy4BHhXnl5P9AWdmB/g
	 HpKff2BrbIAWYmOn0qu47nd4uKjCywpRLw+4xRqobBCsnb64yEI6fiTXglG+mhKHGw/iJ
	 1f2l3O1knG1SHW0+6MHhoetZGdHWLy4DAgXwloIWJ2RhZc5YvZm8bRVD9ZiGK4RQ8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3wUubHUUQJS1orZjXVuB6tEWoxhliH/u0lb5deR56JE=;
	b=hD4wXglKGsnkwFdQEgsBJC7rl32QqfgbON4Sp1LwMH41cwSU0BKSzjh9HSwYlFAdVeDY
	 vXHbr3hO4XSKaDHMaCYZd+yiLhhCWSgIeVBZf5L63c0FQs0QlUuEgNGHwH31Rk2M+svlE
	 tH/d9zYOLwYW7Sc2OEtF4YoXhZfCL9L1enmrDa3QGhjKb71SVZIi2TU5uYbS2EwWCJ2wO
	 LQNfzpNf80/PY2D8uAfnqE4acRCnwt1fxm3OhRsiw5RHiaFObQBncUmTDIC9DnCvlTKKN
	 Vu2gyL3r50GiBO6AifkuWiu3RkQtJvm+hAbOGJBMf/exxiPdhsFvMIermmf4w3p03Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1ezFYxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F9A606A321
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1ezFYxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21AED1F01564;
	Tue, 15 Dec 2026 18:21:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358890;
	bh=3wUubHUUQJS1orZjXVuB6tEWoxhliH/u0lb5deR56JE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=d1ezFYxba4pG7a4taaWY48P1nxZxFg8pBTzNMNCY/uJBz1f9OZ948p7a8LS/Im3gp
	 JdPvlcJKkMfWoNv9xRxWaFGEqWd19iaGG/b8hop6Uoh9d9qlz0DIHGK9nNbOVGKFeY
	 8ig/fMhUuk2g3JHZ6jGvcI+eFJCJeBOT9uMNfwbFkMWvxahXnTo8qdHqai+IOq9I+L
	 PMqjG77+iDW+Y7A3b8t038fdrxMfK0hrNphjzqyPwJKysZj2lEr0FwrmbuXX5oIChj
	 FQT4qsT0LSdCQMLeZZEKZeqcvDA0+KeiMQXF99Uw1u/yaVFJwpNKdqtelEAngtiIyj
	 Ncs5cm14vWmXw==
Message-ID: <sashiko-outbox-271223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v3 2/5] mptcp: reject MP_JOIN earlier
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-2-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
 <20261215-mptcp-reset-mpj-early-v3-2-51bcb67cec7f@kernel.org>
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
Date: Tue, 15 Dec 2026 18:21:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests: mptcp: chk_join_nr() masks missing early MP_JOIN
  rejects
--

commit 3d0c60afed5de79303d1416eb2cb3cf5f933a7f4
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: reject MP_JOIN earlier

This commit checks mptcp_can_accept_new_subflow() when receiving a
SYN + MP_JOIN so disallowed joins are rejected early, tracks them with a
new MPJoinDisallowed MIB counter, and updates the mptcp_join.sh selftest.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/test=
ing/selftests/net/mptcp/mptcp_join.sh
> index 4c045532f1370..1f75f1170a4de 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -1613,6 +1615,22 @@ chk_join_nr()
>  	fi
> =20
>  	with_cookie=3D$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
> +
> +	# The early reject is racy: if missed, the join is rejected after the
> +	# SYN+ACK, as on old kernels without this counter, except with cookies.
> +	if [ "${disallowed}" -gt 0 ]; then
> +		count=3D$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
> +		if [ -z "${count}" ]; then
> +			syn_rej=3D$((syn_rej + disallowed))
> +			[ "${with_cookie}" =3D 2 ] ||
> +				syn_ack_nr=3D$((syn_ack_nr + disallowed))
> +		elif [ "${count}" -lt "${disallowed}" ]; then
> +			syn_rej=3D$((syn_rej + disallowed - count))
> +			syn_ack_nr=3D$((syn_ack_nr + disallowed - count))
> +			disallowed=3D${count}
> +		fi
> +	fi

[Severity: Medium]
Can this elif branch mask a broken early MP_JOIN rejection path across
all join_disallowed tests?

When ack_nr is 0 (for example, "single subflow, limited by server" in
subflows_tests(), where pm->accept_subflow is initialized to false), no
other subflow is completing a handshake in parallel, so early rejection
cannot race.

If subflow_token_join_request() ever regresses to post-SYN+ACK rejection
while MPTcpExtMPJoinDisallowed still exists and reports 0, count <
disallowed rewrites the expected counters to match late rejection and
every join_disallowed test silently passes.

Gating the elif branch on [ "${ack_nr}" -gt 0 ] would keep the race
tolerance for multi-subflow tests while requiring early rejection when
ack_nr is 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-mptcp-rese=
t-mpj-early-v3-0-51bcb67cec7f@kernel.org?part=3D2
