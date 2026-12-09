Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811284;
	b=qgqsZORUhBqQoDeVib6rM5DL06meWdB8YryXUcABTTdABygWtvamfVsCyVxH/2xK0rl5
	 hQl2BXbyS50MUtqS5VRsM73rBwsmdwcK3zTvcslBvWJoGV2CK5yXvdlLciALeGptRDA5H
	 8JkMvK9A+5QLCez0eJY+Q9aj6WNWp89fKekd4+FZMAPVNlDqV4Yei0vbit0DMwPx47six
	 SPXpMHs0MhKWlPKbVPxpLiTtBGKvu4zXwWQzTNcFX545aJk1BYCBdhlMaWkkNgp3t9Sbx
	 S8axdLqFzkerqZQrK25l2vbIK2HtB0pDL63vPDP03uIrOUkNeJLZe6yYUnShCPN7mvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KKY5mqPOQUhT5Hhx8ZoO9lp9O5/R45JC8ggngpbr4us=;
	b=Tc4TVWhZg3+KzSwLHQJDpTNLxUkZ2nbomBxQn7GdsaL+We8mrvvMKnFPIG8SSx+tPgBe
	 x8b0+v+rYRERxLoPk6FA29K6YeG0c4Z+iMN5EOU3kz9WEsG7gq5Zk+INExv09C8kjssMr
	 K18hUAq3b0c6OGW5vY4OPHX+xm8Vps2fPQvCW3316CpGonXXixbWu+MRLtHyPyRtWw8Zm
	 w+UumxUrDU03cdYhgSOUlSs37EN2wYI/FIJ0btDtu+y2iCMq7mU2oeP79HyUupGs/Aebz
	 +2hmc0Xg6rsPehz/HLXK27m7dAEAfq1fVQ89BApadKLgkn3/iJ0I8Az5X4pEEn5AhdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePq0COTc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF42606A339
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 10:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePq0COTc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770A11F00A06;
	Wed,  9 Dec 2026 10:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811284;
	bh=KKY5mqPOQUhT5Hhx8ZoO9lp9O5/R45JC8ggngpbr4us=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ePq0COTcm4AjZGKvwr0wZE48IISomvt95sZDT2bJhfpsqvdmMEmMPv9inelIQv+RV
	 fYDmV1EvkbUO/9rbiETSnYmWQoEHkcCq47o2DGvZMHTK3Sp06QeWmrHTLPgKebnvK4
	 8TnBacw+5mbpiyEvZhNyUHJigw5lQj5kInze/1i5bph+ZSI2S8Ny6BSzLkPtB8ttic
	 Gk+loQ9smVDpLVKl08oURB0Z4V9KEHh369fKISH+6YdfL3ZubpX2IQ9w07I0n0Wv1c
	 jhuJOZZXVIPEwl0/2NDdssUpfIu6x44Y5NAonPu9u3BDBnY/jB6lOTpxrMeBAmcp0K
	 GPV+r2+AjVh/w==
Message-ID: <sashiko-outbox-258482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v14 08/11] selftests: net: msg_zerocopy: add
 MPTCP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <da86b920ffe6107b07f5970022d749982fc28982.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
 <da86b920ffe6107b07f5970022d749982fc28982.1796808587.git.tanggeliang@kylinos.cn>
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
Date: Wed, 09 Dec 2026 10:14:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: net: check_mptcp_support() calls close() before
  checking errno
- [Low] selftests/net: hardcode exit status 4 instead of
  KSFT_SKIP/ksft_skip
--

commit 72cff606a2699b35a559bf9e574d69361dd26016
Author: Geliang Tang <geliang@kernel.org>

selftests: net: msg_zerocopy: add MPTCP support

This commit adds an mptcp test mode and a support probe to msg_zerocopy.c,
and runs IPv4 and IPv6 MPTCP zerocopy tests (including a non-SG round) from
msg_zerocopy.sh.

> diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/s=
elftests/net/msg_zerocopy.c
> index 1d5d3c4e7e872..5218e4a81c525 100644
> --- a/tools/testing/selftests/net/msg_zerocopy.c
> +++ b/tools/testing/selftests/net/msg_zerocopy.c

[ ... ]

> @@ -798,6 +803,30 @@ static void parse_opts(int argc, char **argv)
>  		usage(argv[0]);
>  }
> =20
> +static void check_mptcp_support(int family, bool zerocopy)
> +{
> +	int fd =3D socket(family, SOCK_STREAM, IPPROTO_MPTCP);
> +	int val =3D 1;
> +
> +	if (fd =3D=3D -1) {
> +		if (errno =3D=3D EPROTONOSUPPORT || errno =3D=3D EAFNOSUPPORT ||
> +		    errno =3D=3D ENOPROTOOPT)
> +			exit(4);
> +		exit(1);
> +	}
> +	if (zerocopy) {
> +		if (setsockopt(fd, SOL_SOCKET, SO_ZEROCOPY,
> +			       &val, sizeof(val))) {
> +			close(fd);
> +			if (errno =3D=3D EOPNOTSUPP || errno =3D=3D ENOPROTOOPT)
> +				exit(4);
> +			exit(1);
> +		}
> +	}

[Severity: Low]
Can close(fd) clobber errno before it is checked against EOPNOTSUPP and
ENOPROTOOPT?  If close() modifies errno, an unsupported SO_ZEROCOPY probe
would exit with 1 instead of skipping.  Saving errno before calling close(f=
d)
avoids this.

[ ... ]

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

[ ... ]

> @@ -94,6 +102,30 @@ trap cleanup EXIT
>  ip netns add "${NS1}"
>  ip netns add "${NS2}"
> =20
> +if [[ "${TXMODE}" =3D=3D "mptcp" ]]; then
> +	rc=3D0
> +	ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 check || rc=3D$?
> +	if [[ "${rc}" =3D=3D "4" ]]; then
> +		echo "SKIP: MPTCP IPv${IP} tests (MPTCP not supported)"
> +		exit 4
> +	fi
> +	if [[ "${rc}" !=3D "0" ]]; then
> +		echo "FAIL: MPTCP IPv${IP} probe error (${rc})"
> +		exit 1
> +	fi
> +
> +	rc=3D0
> +	ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 -z check || rc=3D$?
> +	if [[ "${rc}" =3D=3D "4" ]]; then
> +		echo "SKIP: MPTCP IPv${IP} tests (SO_ZEROCOPY not supported)"
> +		exit 4
> +	fi
> +	if [[ "${rc}" !=3D "0" ]]; then
> +		echo "FAIL: MPTCP IPv${IP} SO_ZEROCOPY probe error (${rc})"
> +		exit 1
> +	fi
> +fi

[Severity: Low]
Should these skip checks and exits use ksft_skip from lib.sh and KSFT_SKIP
from kselftest.h instead of hardcoding 4?

msg_zerocopy.sh can source "$(dirname "$0")/lib.sh" to reuse ksft_skip acro=
ss
the probe and default-suite checks, and check_mptcp_support() in
msg_zerocopy.c can exit with KSFT_SKIP.  Since commit "selftests: mptcp:
cover msg_zerocopy test" also builds ../msg_zerocopy.c without -I../..,
including "../kselftest.h" (or adding -I../.. to the mptcp Makefile) keeps
both builds working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796808587.gi=
t.tanggeliang@kylinos.cn?part=3D8
