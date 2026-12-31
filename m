Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711172;
	b=n+QFZ5FvLqXvSabbrkc+nwo6ySCCQGKiBTR/y1AimLCdqVP3F8LfiFxb7hkpbS7GcdFv
	 09bMm1CRulr3LPzhJyxBalxVQSrW/ihyInNv40VIsUJ2DR10ETXm/fES5G0yTbDzExwhp
	 SOygtYCG+BMQse7ubkxOasn+y0oH9pHpLv6N44h8vVNJ2am5fmnAUDOccqfP/1OACfLZP
	 gE4kaVD9vJjoLoymhtLNlF7OjmC/RtGvehIZ/1tXGSthKDqcBpPD6PJFL0lu/r1V120/Y
	 hf/rPqLlO4nNq469qt2cu9hglW0DbQ3/MuLX0myQH0qY9QcgDZZM2guMHIPzhJ6+ihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K7EDQrE6R3QE5xLfNwQtytt+UxeALOwAaHkrChqaET8=;
	b=J2HjQdMlvCSdJarQkcF1lN6SThNt9pH7szyLRcj5movMw/AxCK5k3QVP10yEzg/rP580
	 FALImWsN3Ne5m0FNB9a63tHpHihK5EVXxONYpPIQuaI4WyPBLYAdioCnb1yVhaYw0eUzO
	 zFTtAbp5rzANEbgyGtLYsv8Zwdz0mvhIesb2CpDH3jo43+K0rkxd6jqmiUEMVP5tylJsq
	 PRKQ4/XFyo2I5OkM3MqKaC4wUrE4KBzc53sL1a8k9f/z0niH3dUMCWfs6EbSetSeU1aUt
	 VuPbrMc0O247DUuIc7iB1kUpE9HfJ64HD9NYZXIrKo2hoIJQgTZwIwYZOAFYmt1xYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSVzca3J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E296606A685
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSVzca3J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCA121F000DA;
	Thu, 31 Dec 2026 09:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711171;
	bh=K7EDQrE6R3QE5xLfNwQtytt+UxeALOwAaHkrChqaET8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hSVzca3J5OK/nKpFwnzeDMZm5TI9jR2rjmj3SLhZcfPRkcbSl0AI5rn9mkmWDlRiR
	 g0h5Ie+rddx0oKuvRa17kgH6ieJ4T3rYC5SQwUX7rgRWwrCof6BlHcfCgZmF2GzmLp
	 7F8hgg/xdPAoeKz1JKNamZkmPatcz5utNc0+MJxdyQQ3OJmQ59jnm+M+Q+iyC9zQgB
	 2pPLjMRMOavKtjiddBI/c3qj3zd/yKoEXMYgtzlQGd6zqLzlP3KJq771TDijr69TGk
	 rOsHSNoK5tsqAYaj2GR19mUxuyUUUBRiBdV3ieT99zBw8s9hT2s0oBRsesUSFNaaXM
	 VrUWmMnSOO0Dw==
Message-ID: <sashiko-outbox-293832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selftests: mptcp: diag: Wait for all listeners
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?= <ricardo@marliere.net>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261231-selftests-net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net>
References: <20261231-selftests-net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net>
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
Date: Thu, 31 Dec 2026 09:59:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: mptcp: missing Fixes trailer for diag.sh listener
  wait fix
- [Low] selftests: mptcp: wait_listener_nr() reimplements slowwait()
  polling loop
--

commit c9b3a782232a5b83e6c28a0d0c944658fbb25f8a
Author: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>

> selftests: mptcp: diag: Wait for all listeners
>
> The "many listener sockets" check starts 100 mptcp_connect servers in the
> background and only waits for the last port to listen before counting the
> listening sockets. The servers are independent processes, so the earlier
> ones are not guaranteed to be listening when the last one is. On a loaded
> or low-CPU machine, ss then reports fewer than 100 sockets and both "many
> listener sockets" subtests fail, e.g.:
>
>   31 many listener sockets - mptcp      [FAIL] expected 100 found 88
>   32 many listener sockets - subflows   [FAIL] expected 100 found 98
>
> Commit f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
> replaced a wait for each port with this wait for the last one, since
> listing all sockets once per port is slow enough on debug kernels for the
> listeners to reach their poll timeout.
>
> The "many msk socket present" check before it starts 100 servers the
> same way. A client whose server is not listening yet fails to connect
> and exits, so the expected number of msk sockets is never reached.
>
> Instead, in both places, count the listening TCP sockets with one ss
> call every 100 ms until all servers are listening, for at most 10
> seconds.
>
> The listener failure was reproduced in a VM with a single vCPU and CPU
> load, with 2 failures in 10 runs. With the script and three busy loops
> pinned to a single CPU, the old check failed 1 of 5 runs and the new one
> passed 15 of 15. The msk failure was not observed. With both changes,
> 10 of 10 runs passed under the same load.
>
> Signed-off-by: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>

[Severity: Low]
This fixes two listener startup races in diag.sh.  Should this include
Fixes trailers?

  Fixes: f05d2283d111 ("selftests: mptcp: diag: avoid extra waiting")
  Fixes: 0cd33c5ffec1 ("selftests: mptcp: fix diag instability")

> diff --git a/tools/testing/selftests/net/mptcp/diag.sh b/tools/testing/se=
lftests/net/mptcp/diag.sh
> index 27cbda68144e8..de5e6c91e96d0 100755
> --- a/tools/testing/selftests/net/mptcp/diag.sh
> +++ b/tools/testing/selftests/net/mptcp/diag.sh
> @@ -92,6 +92,18 @@ chk_listener_nr()
>  	__chk_nr "ss -nlHtON $ns | wc -l" "$expected" "$msg - subflows"
>  }
> =20
> +# The servers start in the background, wait until all of them are listen=
ing.
> +wait_listener_nr()
> +{
> +	local expected=3D$1
> +	local i
> +
> +	for i in $(seq 100); do
> +		[ "$(ss -nlHtON $ns | wc -l)" -ge "$expected" ] && return
> +		sleep 0.1
> +	done
> +}

[Severity: Low]
Can wait_listener_nr() reuse slowwait() from
tools/testing/selftests/net/lib.sh, which is already sourced through
mptcp_lib.sh?

Besides avoiding a hand-rolled polling loop, slowwait() bounds elapsed
wall-clock time.  Here, 100 iterations of ss, wc, and sleep 0.1 can
exceed the intended 10-second cap on slow or debug kernels if a server
fails to bind, letting healthy listeners hit timeout_poll first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-selftests-=
net-mptcp-diag_listeners-v2-1-98a3b5511f28@marliere.net?part=3D1
