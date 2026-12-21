Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852008;
	b=i78IEAtYIXIOtCf3AcTgZhSUY/htywRpPpziIube85s13/4uyBqQJmrk8Fk4RPBvzqDa
	 LdxRLdWfOGeGcHD58Y6lFtJ6rhP8R6rV/ojZd52Z5vkMojYTWeRDYID5oYYUgN2fT853j
	 EA/rk2ua1yPtxix1tJze5JZcYHoNzF4sErJbIVD7kDY9ws9GIXKI8fgnGKFoO/8wg+zO7
	 pr5BrQPQx3Lt1OfEQiYWpliODFN78HO/Bx0sh0Wg/BUmbyuTzbpicE4ZkMuFpRRcuf09f
	 EpGRKK7HeeIL3GD03jjsHmL3dNa1JAKFhV62ZFJqPHC5Do9rrWhvwmcD39+oazZhV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8+nKFwrXUPW2EvHWHAVvmUxbT8zYlqkuciNAwi9VX4w=;
	b=PCuoLFpOywPd1bUCQDlnDynQkKxCwXsAqgPnk3ODuq7ynADRWenoBr7xKIN5Ub+xrznn
	 qZXg8eExiTa3KakjLoe6qWnwK5LUAQuqPHQlVKfha1a7mAgA+U4JkFpojAt4PlwYapn9g
	 lBOUkWatPmP2G87zWLBRQ9vA7Yjn4EVfpIX+16LxZuN4usXzTGJFyCaE792im5pryIUVW
	 pynqTq8fMybZvh2ebx5NNXYprvp30ubdm93f+pJu1XUXQ4Qc9Dwiot4kxxMu61I9X/OLt
	 UQIK5xB2YP5a+uBB0WUwFal0ivHNeYBINyi2/JoYeAxTOUm5L863fPPnbdX3pJfdGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flxi5B2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC0B606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flxi5B2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F381F000D9;
	Mon, 21 Dec 2026 11:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797852008;
	bh=8+nKFwrXUPW2EvHWHAVvmUxbT8zYlqkuciNAwi9VX4w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=flxi5B2+chj+x5TeRghNIzm6GuDkizf4KXAlhXOS58LTJsjIucBVNq5wFEnlOge21
	 6QpchqqYWaYJEUVNJ0qkznqTUfOBkTJwdCyYo85tEbbJ4BcgvyNZEsWtv4ONNiiKwA
	 b/0IHsOPwG5Gr2stqhGBNG4pf8KW5NFsiu0NadqGZFnxHW5Hnnyebe/j8g3DwkHQ/Q
	 DhxgyuE3PoT7jPb9AXwfmpPs1EcXJL7hOMEeCr0uR0agKazlkUFQC3FHqrPhJMeDef
	 igx36QLaxuIZdXZjqbAukqHz1xo7DX/eseVQ1RyaHpBasGSj0bUSDR5/Fs9QQHiQNm
	 q3tW6VgyhgETQ==
Message-ID: <sashiko-outbox-281535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v7 14/15] selftests: mptcp: join:
 explicitly remove userspace pm addresses
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-14-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
 <20261221-mptcp-pm-userspace-id0-case-v7-14-afe925038cce@kernel.org>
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
Date: Mon, 21 Dec 2026 11:20:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: early exit in userspace_pm_has_addr() orphans
  run_tests()
--

commit 8e9017d25eed9cff6eb9a7e7782dd765799abe17
Author: Geliang Tang <geliang@kernel.org>

selftests: mptcp: join: explicitly remove userspace pm addresses

This commit updates the userspace PM selftests in mptcp_join.sh to
explicitly remove address entries via userspace_pm_rm_addr() after
removing a subflow, while keeping compatibility with older kernels where
the address is removed with its subflow.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/test=
ing/selftests/net/mptcp/mptcp_join.sh
> index 36db404813d6b..ae2e1ced8fa97 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -3964,6 +3964,14 @@ userspace_pm_get_addr()
>  	ip netns exec $1 ./pm_nl_ctl get $2 token $tk
>  }
> =20
> +# $1: ns ; $2: id
> +# With older kernels, an address was removed with its subflow
> +userspace_pm_has_addr()
> +{
> +	[ -n "$(userspace_pm_get_addr $1 $2 2>/dev/null)" ] ||
> +		mptcp_lib_fail_if_expected_feature "addr kept after rm_sf"
> +}

[Severity: Low]
Can this early exit orphan the background run_tests() subshell?

Both modified subtests in userspace_tests() call userspace_pm_has_addr()
before kill_events_pids and mptcp_lib_kill_group_wait $tests_pid.  When
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=3D1 and userspace_pm_get_addr() is
empty, mptcp_lib_fail_if_expected_feature() exits immediately.

cleanup() tears down the namespaces without killing tests_pid in the root
netns.  Killing mptcp_connect wakes the orphaned subshell in
do_transfer(), which recreates leaked /tmp/<ns>.out files via
mptcp_lib_nstat_get() and prints spurious failure output after exit.

As endpoint_tests() notes, tearing down tests_pid and event monitors
before exiting (or tracking tests_pid globally for cleanup()) avoids the
orphan subshell and leaked /tmp files.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-pm-u=
serspace-id0-case-v7-0-afe925038cce@kernel.org?part=3D14
