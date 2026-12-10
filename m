Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886787;
	b=5MJfcuJAXPc2CGRid3Flet16jgxd11CJ9c7jYGtRvZTIYGvJ1il8KQc7Yw3revKJsRea
	 G6bHODeI2RrHzrCRMRsqlym8Nm2VeVW9DWwQ1FVoFGsmKBa2Q0UFTVCobdAFebJIpPsgG
	 lSjqPrwrkWD8CFMP72r6P9teRVGSMfz0qPybVcZCyfgCvgF7kJRXwOuOxBBlNfW7HRB1+
	 2PmW1X9vZWWDZHyZcpd28SL9WnDGX4GCOkr2CWE80d8hihVmCcuMIWfPn/c7HiXWPnoc9
	 yaPcekKtLQbPFWcFq8vmPeIUe7gnX1F+9nZbBp3clYrokru1u8jtrkKQCjdUDUlqv+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3XQ7ympqm5MNuXhJQHnWjAVI0XnCHmxAs4podtT3Sr4=;
	b=w0oOyJ/dxogOrOpZrLFwqe8UuzJ+WNwEuQiSRPZz0Q5uD6djj2F0HCATwmw+mdTil3XC
	 mONk7+phnNBcOupbWsI29NJOcciMhe8MQYmExCko1kuUKyqKM812fNczlzOV/Ozsj4p2F
	 o7Z+VcPjVY7novl2ZFWS4lf48bzu3QHfspvdg2fbMWgkE2F/ltrItxEUR9BzUhNueLuQd
	 zuzWNnoXufn7g5eFjDuDYQ3+3EkgYnIuLxT3j+hDN0BhUQECWxOJw2MQMmLqcK3VmDStp
	 VxrOIifwkGXabu5RJKz2AELJegYqEW/BZ+oKWYV2YNaOwrXACQuA2RuDbTP3h8KDKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hk/1b8OL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F8B606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 07:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk/1b8OL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABE5F1F0092B;
	Thu, 10 Dec 2026 07:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886786;
	bh=3XQ7ympqm5MNuXhJQHnWjAVI0XnCHmxAs4podtT3Sr4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hk/1b8OLvr14Lp34osHlqIYKf+IZjNAqpCVa+PPQCQOLVQ3rgQEd36EiPckJTMK8z
	 QfgaoWAx14f8jI6JhNXoa7dwWEvJSDHq8eWo5B5TSOekjBur2fs+VW3EvB+ruy29+M
	 0vE470eYvNqh1BQ9e1d76Q2vy0cTAnQGE94Gw60b9Cky8sHlTP83noNuLnkdUN8AvZ
	 RH3T+LRI52qbfaZaZhVlHAuAnG7zoVe2bx1mQVaB675h2Rpz5amVASG7XBTtyIE+ZW
	 60MXo7PgVcvd0kTgfpq+tD1bhQJV52ekOt/ozQsBbpXVs+weON1J4H81QD1gcP2lw/
	 NuysSYnIRoghw==
Message-ID: <sashiko-outbox-260383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v16 12/12] selftests: mptcp: sockopt: check
 RECVERR errqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <b22bf5204e4a7434c6eda905fe6da9550c867a22.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
 <b22bf5204e4a7434c6eda905fe6da9550c867a22.1796884991.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 07:13:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/mptcp: test_recverr_errqueue_one() masks EAGAIN
  failures as PASS
- [Low] selftests: mptcp: unchecked nft reject setup in mptcp_sockopt.sh
  init()
--

commit e80cadd88d1e749cbf7e6730e146711e4df78fca
Author: Geliang Tang <geliang@kernel.org>

selftests: mptcp: sockopt: check RECVERR errqueue

This commit extends mptcp_sockopt with ICMP error queue checks for IPv4,
IPv6, and v4-mapped IPv6 sockets using an nft reject rule in the sandbox
namespace.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/te=
sting/selftests/net/mptcp/mptcp_sockopt.c
> index b8158a1198eba..0ace088116e20 100644
> --- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
> +++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c

[ ... ]

> @@ -833,6 +837,149 @@ static void test_ip_recverr_sockopt(int fd)

[ ... ]

> +	if (check_ee_record(fd, origin)) {
> +		if (!expect_all_features()) {
> +			fprintf(stderr, "ICMP errqueue not supported, SKIP\n");
> +			goto out;
> +		}
> +		xerror("no ICMP error record after rejected connect");
> +	}

[ ... ]

> +static void test_ip_recverr_errqueue(void)
> +{
> +	test_recverr_errqueue_one(pf =3D=3D AF_INET ? "127.0.0.1" : "::1",
> +				  pf =3D=3D AF_INET ? SO_EE_ORIGIN_ICMP :
> +						  SO_EE_ORIGIN_ICMP6);
> +	if (pf =3D=3D AF_INET6)
> +		test_recverr_errqueue_one("::ffff:127.0.0.1",
> +					  SO_EE_ORIGIN_ICMP);
> +}

[Severity: Medium]
Does skipping on EAGAIN here mask ICMP errqueue regressions as passes?

When SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is unset (the default in
kselftest runs), an empty MSG_ERRQUEUE makes test_recverr_errqueue_one()
return normally and exit 0.  do_mptcp_sockopt_tests() in
mptcp_sockopt.sh records exit 0 as a pass for sockopt v4 and sockopt v6.

Even if skipping is intended for older kernels, test_ip_recverr_errqueue()
does not remember that the ::1 check succeeded.  Since commit "mptcp:
forward ICMP errors to the msk error queue" added both origins together,
letting ::ffff:127.0.0.1 still skip on EAGAIN hides v4-mapped regressions.

[ ... ]

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh b/tools/t=
esting/selftests/net/mptcp/mptcp_sockopt.sh
> index ef2738720e249..719ce0894faa9 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh
> @@ -70,6 +70,12 @@ init()
>  {
>  	mptcp_lib_ns_init ns1 ns2 ns_sbox
> =20
> +	ip netns exec "$ns_sbox" nft -f - <<-EOF
> +		add table inet recverr
> +		add chain inet recverr in { type filter hook input priority 0; }
> +		add rule inet recverr in tcp dport 12345 reject
> +	EOF
> +

[Severity: Low]
Should init() check the exit status of loading this nft reject rule?

This rule needs CONFIG_NF_TABLES_INET, CONFIG_NFT_REJECT, and
CONFIG_NFT_REJECT_INET, which mptcp_lib_check_tools() does not verify.
If nft fails, connect() gets a TCP reset with an empty error queue, so
mptcp_sockopt either silently skips or reports a kernel errqueue failure.

Checking the nft exit status here (for example with
mptcp_lib_fail_if_expected_feature and gating the errqueue check) would
keep setup failures distinct from kernel errqueue failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796884991.gi=
t.tanggeliang@kylinos.cn?part=3D12
