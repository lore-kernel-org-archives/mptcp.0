Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944673;
	b=tQhan804BhVn9FWFb8dvwvwjQca34awvQreUNMfGZU234QCWQ5C05+DbacMmBIEzLQRk
	 QxhIxw/CUK0SnolypjuMU54jELrB77rBQXm0FSnErMBfeZ8GGGNezmM0JCX2A4W7bcBzV
	 vMFGdpVSrfHTv+jQ69ohNZBIdXyc5rVmyusqytBXoBKWL73F5XA9BvciwunKXRe8wEAER
	 8G2fcFUJQoRWN4B3cWx4+PDtM+yFwyuFqN+QSap+HuGpPd0ekl5PlyxFC+i0FvrIw8g6/
	 e5CtpR4jXrf+fsfPiYiu+9oboFXZLd7o1vPz4NtDhupj1pwD5KNa2eprTz/cdE4EjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QpaWZVOhpbRi5n9RFsqBDD77BMJqmPw8YJNGFoKkE6Y=;
	b=2sKJXjyXgJZ9rim+bv8SRf0kwArGx4o/XvLPiTvFSdm723hr5Zz68N3RecUJyWcU4CEU
	 Urxnduw4AQ0Oh28ikSih7PlFkFaG6/43TwPUUbQ8OItCMYhx9neCcnllpQmy3r0tjOYJZ
	 Ek6OglojAsr7BVsjYLRsPywo6XHpPncQaBalGJfdKQSytQFim9PyEjYfltlO8v28k6xH+
	 GMTQIsw6+iSCPIyhwBMpsgMGe0gUArC7t//tcTLXLu9BKY0jjKxrOzlnZ1DAhsQC8HgUh
	 pyPiCd9EItwLvhy9eD1Ef+Ky7yEmjQZHUodk5MgIinB+7sMxa1KWd38bEHUcrMXN8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZExtUePu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6DF606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 13:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZExtUePu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98E01F000D9;
	Tue, 22 Dec 2026 13:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944673;
	bh=QpaWZVOhpbRi5n9RFsqBDD77BMJqmPw8YJNGFoKkE6Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZExtUePuY7p8/qMHgu6sgBFSX/pfauBxMXiTQbPf0kttBQslbJfPEE91R5d4byuzL
	 3SoBWgc93YPxN1n8uv7iEjhGwGhFtbvmQ4nsFxJFtcVcFP45XU08cl659IukntxXfA
	 z+vu6x90FfTNE1D722ShKZg5sRJj7HNkUshr0i1KFcAajEeIyrw+vfFlai2/PEv3jD
	 5mTUw2f11xbsejxoVfZh7Jt+/kOJtBQ+jEZOMcEeVBXGyQtglN40GLyiqBwlsaoUQ9
	 sP0nR2UUfgSF7ynZa+317EIbHDrIHfrsZWZWAJOPfPK2AeO8XkTE1gIUczHNfUEkxE
	 rhoT2LXk+sQWw==
Message-ID: <sashiko-outbox-284345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 11/13] mptcp: pm: bound extra_subflows
 admission on userspace PM
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-11-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
 <20261222-mptcp-cmason-fixes-extract1-v1-11-1869f51c504b@kernel.org>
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
Date: Tue, 22 Dec 2026 13:04:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: pm: U8_MAX extra_subflows cap still wraps
  mptcpi_subflows_total
- [Low] mptcp: Fixes trailer cites e99c1ca89071 instead of 77e4b94a3de6
--

commit 77fda3d1e634842776bc32756bf96ecc89657dc1
Author: Tao Cui <cuitao@kylinos.cn>

> mptcp: pm: bound extra_subflows admission on userspace PM
>
> mptcp_pm_allow_new_subflow() increments the u8 extra_subflows counter
> for every accepted MP_JOIN on sockets using the userspace PM, without
> any limit. A peer establishing more than 255 live subflows wraps the
> counter back to 0, which then makes the underflow guards warn on the
> next subflow close, and corrupts mptcpi_subflows_total reported to
> userspace.
>
> Refuse new MP_JOINs once the counter has reached U8_MAX, so that it
> cannot wrap anymore.
>
> This issue has been reported by Clashiko, while reviewing the patch
> adding the guards. It has been reproduced with 256 MP_JOIN subflows:
> the counter was then back to 0.
>
> Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflow=
s underflow")
> Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629
> Co-developed-by: Quanye Yang <quanyeyang@proton.me>
> Signed-off-by: Quanye Yang <quanyeyang@proton.me>
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

[Severity: Low]
Should the Fixes tag point to 77e4b94a3de6 ("mptcp: update userspace pm
infos") instead?

e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows
underflow") only added the underflow warnings at the decrement sites,
whereas the unbounded increment in mptcp_pm_allow_new_subflow() was
introduced by the earlier commit.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index ba4de4a7fd2b7..3579c76909c8a 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -563,9 +563,11 @@ bool mptcp_pm_allow_new_subflow(struct mptcp_sock *m=
sk)
>  	if (mptcp_pm_is_userspace(msk)) {
>  		if (mptcp_userspace_pm_active(msk)) {
>  			spin_lock_bh(&pm->lock);
> -			pm->extra_subflows++;
> +			ret =3D pm->extra_subflows < U8_MAX;
> +			if (ret)
> +				pm->extra_subflows++;
>  			spin_unlock_bh(&pm->lock);
> -			return true;
> +			return ret;
>  		}
>  		return false;
>  	}

[Severity: Medium]
Can capping extra_subflows at U8_MAX still wrap mptcpi_subflows_total to 0?

In struct mptcp_info, mptcpi_subflows_total is a __u8, and
mptcp_diag_fill_info() computes it by adding the initial subflow:

net/mptcp/sockopt.c:mptcp_diag_fill_info() {
    ...
	info->mptcpi_subflows_total =3D info->mptcpi_extra_subflows +
		__mptcp_has_initial_subflow(msk);
    ...
}

When a peer establishes 255 MP_JOIN subflows while the initial subflow is
still active, 255 + 1 wraps to 0 and getsockopt(MPTCP_INFO) reports zero
total subflows.  Capping extra_subflows at U8_MAX - 1 would prevent the
wrap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-cmas=
on-fixes-extract1-v1-0-1869f51c504b@kernel.org?part=3D11
