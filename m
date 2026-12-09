Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799982;
	b=GU/JQM8GaLj2Dze4s8oce92AslmEw8HJ6odj5jvRzC3jNLzFwU9/Ahg6jGOKOztxayw5
	 lt+si9aCcZkOOTtBZwwTvQG+PPpht1yqXeGWFNW3hvSQ5RwqzA7LXBXJFY1NAe3d8oVIi
	 2i5N5K8pccvuiJApkljYO4s65STlnYzJYWqrc6i9jdvKwYk+MGE5lq6l28vkRICg22WB+
	 9vIVXcjxhNgAgrDv3S+zo4JggMnOvN/gAkh4e5T+Ey36xPYk9WVlQtkaQm2YD84yQCv9l
	 ss+tmeREVZz9aRe/JUne2SsHksAHPhr82oFq//ji8Wf6fJ04RDwb8qtF77Zwy3TjgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799982;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jUYdV8ri1MEO4r7pPUJe4wKnAQZp6562kvJFz9V5aFk=;
	b=qarhDXxH1LRR06XJhB2OIQo8k/L26GDUh4olyKALcayzJMWVfVtv2pjJf7BirxMgcImO
	 1a6OPXD1ZAPbZEfZp3YrNyi621UClYRGOUZbYionta5f7U7hmQSYJc2IzEQrkPuZVfktn
	 Bt9bcO7Txqc6HbCELZ4+kZLOyJi8c/YpGIyL9DtHVNyFAboZ3YNKHwi74GjlApB8r2yZZ
	 O/lDwRZ10xF6xMvnfB/GAkefRVu3N9QXwqBab/vb+BBqvjDgxJvlQgetDlzBjtqVpWe90
	 LI6mrZLcroFGVLl3IS/HoKtuahE6LoiVtvyfG/p62W1nkxTY61zeTkjcpckWy8W7LGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAF3CnEG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50858606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 07:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAF3CnEG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007E81F0092B;
	Wed,  9 Dec 2026 07:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799982;
	bh=jUYdV8ri1MEO4r7pPUJe4wKnAQZp6562kvJFz9V5aFk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dAF3CnEGwfSfpCNFNDgM4Hj4zz5fr72KORQWmhoWQQNStVPeCI/4CNtGNj6Kd3a3h
	 ib026GZgOUYtH3z71E28DHTMycBm+ya+CowDVtDWyQRhAAj+uBD7Vdai1QYOKQYnZ+
	 Gn178yhKBMa78c0hVK1S9+XCSiFy8datj5Yhj+u49l6HI2gt4jdvhxIbOsfSj2usCT
	 e3X3QYz/e2RECT+Nn/aVIfZqXqLgMQZ9EaEE3HAmU7I+7GzIVrGLyDKH5mU6iCKyrN
	 k5XvamQ05Rej8D72qbOVnaEwCm6J/zN4/vP1ll0245Fauc34XBrMyh8MWW5KkdYfwG
	 0NooQOBRxh+fA==
Message-ID: <sashiko-outbox-258199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v13 07/10] selftests: net: msg_zerocopy: add
 MPTCP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <ee8850999d299fa546b63645f39c172d191bd362.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
 <ee8850999d299fa546b63645f39c172d191bd362.1796798997.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 07:06:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests: net: MPTCP probe masks errors as KSFT_SKIP in
  check_mptcp_support()
- [Low] selftests: net: silent skip of MPTCP sg-off round in
  msg_zerocopy.sh
--

commit 6d7a54714ad28d00b83bc87906944fdfcfa4060f
Author: Geliang Tang <geliang@kernel.org>

selftests: net: msg_zerocopy: add MPTCP support

This commit adds MPTCP support to the msg_zerocopy selftest, including a
probe mode to check MPTCP and SO_ZEROCOPY availability and an extra zerocopy
round with scatter-gather disabled.

> diff --git a/tools/testing/selftests/net/msg_zerocopy.sh b/tools/testing/=
selftests/net/msg_zerocopy.sh
> index 28178a38a4e7b..9afbc283e8b7c 100755
> --- a/tools/testing/selftests/net/msg_zerocopy.sh
> +++ b/tools/testing/selftests/net/msg_zerocopy.sh

[ ... ]

> @@ -94,6 +102,17 @@ trap cleanup EXIT
>  ip netns add "${NS1}"
>  ip netns add "${NS2}"
> =20
> +if [[ "${TXMODE}" =3D=3D "mptcp" ]]; then
> +	if ! ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 check; then
> +		echo "SKIP: MPTCP IPv${IP} tests (MPTCP not supported)"
> +		exit 4
> +	fi
> +	if ! ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 -z check; then
> +		echo "SKIP: MPTCP IPv${IP} tests (SO_ZEROCOPY not supported)"
> +		exit 4
> +	fi
> +fi

[Severity: Medium]
Can these probe checks mask real failures as skips?

check_mptcp_support() exits 1 on any socket() or setsockopt() error without
checking errno, and msg_zerocopy.sh turns any non-zero exit (such as a
missing binary or EINVAL) into exit 4.  Because the default suite accepts
exit 4 as non-failing, real failures silently pass.

Having check_mptcp_support() exit 4 only for unsupported-feature errnos
(EPROTONOSUPPORT, EAFNOSUPPORT, ENOPROTOOPT, EOPNOTSUPP) and skipping in
msg_zerocopy.sh only on exit status 4 would keep real errors visible.

[ ... ]

> @@ -158,4 +177,12 @@ do_test() {
>  do_test "${EXTRA_ARGS}"
>  do_test "-z ${EXTRA_ARGS}"
> =20
> +if [[ "${TXMODE}" =3D=3D "mptcp" ]]; then
> +	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
> +	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
> +		echo -e "\nipv${IP} ${TXMODE} sg off\n"
> +		do_test "-z ${EXTRA_ARGS}"
> +	fi
> +fi

[Severity: Low]
Should this print a skip reason when ethtool fails to disable scatter-gathe=
r?

Stderr is discarded and there is no else branch, so if ethtool is missing or
disabling sg fails, the non-SG fallback round is skipped silently with no
indication in test logs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796798997.gi=
t.tanggeliang@kylinos.cn?part=3D7
