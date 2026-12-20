Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726346;
	b=Z1T7Qt2Nm5LAoaSMrnC8f7AWYs+R5ipFkPQaE0GR3RJNX1rUCYopXTZf6hOusbuiy1Mp
	 t2gdyA1mSv2khqFNJcrmJmKz9DR6K1PkX3izOvfyBwVjJb/OXYT/fpIKmX1aJcQz0oy9D
	 r0fWYHD2R8qBpoTRfxV0JGbiI9R6eAapn5qmgtQfRWaPEP8K4pCp/IVzdjHVT/J8Tk33/
	 MZ2KuZKsayTiUkBDjCa2wWUJJyMsozxETGd82lPNrXJN52blDysGz2/jC4Bs6HeWapHgo
	 Y3wl/YSnk3AT3jcmCXj+mXDc/yjsJQAoVxgKtB+HUZhb/ULnHfOoU+ps1qfzdO0rA3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AkR7rIAaDtCpRR42nORv3eEK9inIH2eMRLgDZpVxJ0U=;
	b=k213v+D231tnt6AMWi7hsX+mXeSzFbseuVoEM3Y2fhRyZ4c3KTjuYAnidQ9hNlimSfbZ
	 xDvatE4xocUjLes3L8cYmyn0RjRaNdsdeGabcJydxEE4+L+MWznMwo/Ms6uz4e6BL6fsl
	 862bZPflVVoJ3I2wJDd08hgLjERm57goK0RHQjJpxyfw7ORJyBGs0490PNRAHn2tbf5QR
	 NuUNHArERnx72p4I8+KZhVU3KUftnO2qpDdTP+8v0KyegYFGifvvAxOzKYPMVcOfvEHeN
	 YY9JJhIHcODq0MR7XQIYC29mJTisSRKT1fkLjzQt9sKHKVNlvlU4P4lraLHbs4tc97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNTK2+3m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EEF606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNTK2+3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F21B1F000D9;
	Sun, 20 Dec 2026 00:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797726346;
	bh=AkR7rIAaDtCpRR42nORv3eEK9inIH2eMRLgDZpVxJ0U=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MNTK2+3m0lPgGGLbKkVPO29ctyUUduxb+G+LnrWqe2uDYykU44Z0xEee+XjvAwL30
	 WVEAEm2QIL1ToBtaosYtUufLkkiV0+TLfMpfJOUvl9ZdHPkbBtYkglHSVXXdVuuFqW
	 TvCeOAjv2O1rZqZjGlixqXBf3XkPGvgZqrohmW5P0QJoIo/soElcWI2zyCEN9SLDUx
	 wASq3lGUEaccmHa4KIQE20CG2asnrU2lxnO/+N5pokbMhHwEjvS3onX5Uh7SBAv2k8
	 nKzyytpATG5JVco/9ZzY/g5sXznpRWnj7ZvAsI8rfWvL5rvcWmdUagf+rm1QqNeW3M
	 84UD0b/VPVy5g==
Message-ID: <sashiko-outbox-279957@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 5/6] selftests: net: msg_zerocopy: add MPTCP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <6af8191fee4eb6f2395eeb354160abfbc4ca42ca.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
 <6af8191fee4eb6f2395eeb354160abfbc4ca42ca.1797725557.git.geliang@kernel.org>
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
Date: Sun, 20 Dec 2026 00:25:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: net: check_mptcp_support() silently exits on
  unexpected errors
- [Low] selftests: net: msg_zerocopy.sh hardcodes skip exit code 4
  instead of lib.sh
--

commit 14b351039cf9d90ff78bd37466674088cd712d66
Author: Geliang Tang <geliang@kernel.org>

selftests: net: msg_zerocopy: add MPTCP support

This commit adds MPTCP support and a feature probe mode to the
msg_zerocopy selftest, runs IPv4 and IPv6 MPTCP cases in the default
suite, and adds a zerocopy round with scatter-gather disabled for TCP
and MPTCP.

> diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/s=
elftests/net/msg_zerocopy.c
> index 1d5d3c4e7e872..49e864765754b 100644
> --- a/tools/testing/selftests/net/msg_zerocopy.c
> +++ b/tools/testing/selftests/net/msg_zerocopy.c

[ ... ]

> @@ -798,6 +805,32 @@ static void parse_opts(int argc, char **argv)
>  		usage(argv[0]);
>  }
> =20
> +static void check_mptcp_support(int family, bool zerocopy)
> +{
> +	int fd =3D socket(family, SOCK_STREAM, IPPROTO_MPTCP);
> +	int val =3D 1;
> +	int err;
> +
> +	if (fd =3D=3D -1) {
> +		if (errno =3D=3D EPROTONOSUPPORT || errno =3D=3D EAFNOSUPPORT ||
> +		    errno =3D=3D ENOPROTOOPT)
> +			exit(KSFT_SKIP);
> +		exit(1);
> +	}
> +	if (zerocopy) {
> +		if (setsockopt(fd, SOL_SOCKET, SO_ZEROCOPY,
> +			       &val, sizeof(val))) {
> +			err =3D errno;
> +			close(fd);
> +			if (err =3D=3D EOPNOTSUPP || err =3D=3D ENOPROTOOPT)
> +				exit(KSFT_SKIP);
> +			exit(1);
> +		}
> +	}
> +	close(fd);
> +	exit(0);
> +}

[Severity: Low]
Should check_mptcp_support() report errno before exiting on unexpected
socket() or setsockopt(SO_ZEROCOPY) failures?

Elsewhere in msg_zerocopy.c, unexpected syscall failures use error(1,
errno, ...).  With bare exit(1), msg_zerocopy.sh only prints the exit
code and the test log loses the actual errno.

Using error(KSFT_FAIL, errno, ...) and error(KSFT_FAIL, err, ...) after
close(fd) keeps the same exit status while preserving diagnostics.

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
> +
>  	[[ "$ret" =3D=3D "0" ]] && echo "OK. All tests passed"
>  	exit $ret
>  fi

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
Can msg_zerocopy.sh use ksft_skip from tools/testing/selftests/net/lib.sh
(or a named constant) instead of repeating the literal exit code 4?

msg_zerocopy.c uses KSFT_SKIP from kselftest.h, while lib.sh already
defines ksft_skip=3D4 for the net selftests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797725557.gi=
t.geliang@kernel.org?part=3D5
