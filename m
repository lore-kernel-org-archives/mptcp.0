Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998922;
	b=EL5m+cpnaepNpSspt8ztnOR9/iwLDZk/WpP7F2u0y+C3VRC3jkXfXOMRx+jESWSGi0wI
	 BVeC1hQPkiY/EK6u+NXhJQFGdal86cPzCHv3xCUl0sMA1dLVwIckJXv96AG71lFFDtgAn
	 41TBE5wYtrHxzc362XX2zX8U0I5ALBDYrwM+ESCKlzoakoDRa+JdjXr7A1j2UF/tEtrSX
	 XL6PCCQ2j9KfujJzwRZXzT4u34jjmyzrj6U69IOx1e2fqF54cX70d9A/wm/wXdhsLsnev
	 j2MTWNOT1/dFuwvlm4wqPN67eXue15F5ucRVe9K5WJuoRzruRg85fMIXmU+/MKqDX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998922;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LEI/K5P+mg0hnzFn8MZw/BEHNuc+qlA9gcLNma+i5tI=;
	b=MKeG5Hn5ls4ty6ZdQebSbQpYd+/m5HiVokIJ2ZKa834vsMazeElzcNXwPetGzxpxkIMD
	 7oac5GsZHxtM9LprT8DtWPYzN0XXOfaazcnF5G3Zld0uYZ9M3/7fxf829Fq8EOw3o09gn
	 VEOV2XpMnOpiGNZLdvUBm7fWo8+eQw9NjKof0wqC+zg5qOtBsEN7+AAslVySfhnAresoI
	 UbgeGoMg2QFIFbmeXcexMiNp+g/h2byVfX70kNZgsNZznip+jABSDxzaR7wz9vNGKT/ul
	 NX4V9mn188GpV222djGBmLucOFq+WBM3CrjoI8+uqSX8k+R/923JuvhkFVyoWX0WUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxlQIG1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F52606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 04:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxlQIG1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226C41F000E4;
	Wed, 23 Dec 2026 04:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998922;
	bh=LEI/K5P+mg0hnzFn8MZw/BEHNuc+qlA9gcLNma+i5tI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MxlQIG1PED9Av0rqhp/gZYfAMGl+J559kcvtIbLzfYyWE+IdMsasx/Zuw8tlYMVd6
	 13fhrAAXmmSpOG/5C/i5uNnj+ONX9PG3ax1BxMLfIMe2VFfgenM9XFgCpRYFYfIyrt
	 15hdoRpPOu6XkNy5TQXKiczifx0MmFCrVJ5OdQBsGGfqW/0iyWukWAj/I8VYgVRhGe
	 fPoDxoLu+4bCAOGxEmFon4bPQ2XyfwicgR9qXjkGLWKFK3UfnAjin2R/JQtsn6S6Ox
	 oRs33AhhMnnk1zSDkMp1F16LW3pd5u7IjNWqZ5V9IFtBwhnRDLSLchg17AfibFU4pV
	 roa0xRVs7qSvA==
Subject: Re: [PATCH mptcp-next mptcp-net v7 14/15] selftests: mptcp: join:
 explicitly remove userspace pm addresses
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Wed, 23 Dec 2026 04:08:41 +0000
Message-ID: <179799892167.3131.12633819406815034546@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-14-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-14-afe925038cce@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] selftests: mptcp: early exit in userspace_pm_has_addr() orphans
  run_tests()

--

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -3964,6 +3964,14 @@ userspace_pm_get_addr()
>  	ip netns exec $1 ./pm_nl_ctl get $2 token $tk
>  }
>  
> +# $1: ns ; $2: id
> +# With older kernels, an address was removed with its subflow
> +userspace_pm_has_addr()
> +{
> +	[ -n "$(userspace_pm_get_addr $1 $2 2>/dev/null)" ] ||
> +		mptcp_lib_fail_if_expected_feature "addr kept after rm_sf"
> +}
> +
>  userspace_pm_chk_dump_addr()
>  {
>  	local ns="${1}"

[Severity: Low]
userspace_pm_has_addr() runs mptcp_lib_fail_if_expected_feature() in
the parent shell. When SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1, that
helper does exit ${KSFT_FAIL}.

Both call sites in userspace_tests() are in the middle of a subtest.
At that point the background run_tests() stored in tests_pid and the
event monitors are still running. kill_events_pids and
mptcp_lib_kill_group_wait $tests_pid have not been called yet.

If the address is unexpectedly gone after userspace_pm_rm_sf(), the
EXIT trap cleanup() deletes the temp files and namespaces. Nothing
kills or waits for tests_pid, which runs in the init netns.

Once cleanup_ns() kills mptcp_connect in ns1/ns2, the orphaned
subshell wakes up in do_transfer(). It then calls
mptcp_lib_nstat_get(), which recreates /tmp/<ns>.out after
mptcp_lib_ns_exit() removed it. It also prints fail_test() /
mptcp_lib_pr_err_stats() output after the script has already exited.

endpoint_tests() already handles this. It kills tests_pid and the
event pids before calling a helper that may exit ("after the cleanup:
this exits when all features are expected").

Would it make sense to do the same here? One option is to record the
result of the check and only call
mptcp_lib_fail_if_expected_feature() after the cleanup at the end of
the subtest. Or would you prefer to track tests_pid globally and kill
it from cleanup()?

This only matters on the failure path. Still, the stray output after
exit makes a real regression harder to read.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce%40kernel.org
