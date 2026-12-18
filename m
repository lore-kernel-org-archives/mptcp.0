Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617823;
	b=JI0VPLGOCDlNpbpdrmVu5ORwIDS5CdJzOEvr03JFuARaDC1+qr3+CgbH6xYgdC5WHWkt
	 4fy4pvj8/VGTbI6hdAwZyrKKK69NlXFDgu3IRQWzu0zRUmudklcGDQlXPTTbp4oo13To3
	 SDxX7QFmJqKBNZErEvplVUz2JrvxmXqJTxrjcT2E//oy+DBX/f8eA7/q9NNNwC7YYOj3w
	 1G/23u9YFgPhvYbL3vuzJCGGTNB3t753laEulY6xsaIlBmZAwaa+gU+KpijkOCNtUZSnn
	 EGNoFmc6ZE/frH2Ky7sFvY19MZHiGhxQoFL9nTM4rv0sl0VGCnxLC6TySJnk1lEeICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617823;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N/CEEwkJPR21+0cTdFBC8npqedvFQlMcmzmZSD0/n7Y=;
	b=YbQJYPnPmJ5L35/YypiUWTEglhP32NE2WCKzXXK3APJC0FWaEJr/pti3Bb9cTbeg2sDi
	 3kwVTTHtwqmK9PjHBjF8HgIVbhr/CBLlOJJpqW5auzgNJAS0/50Aurw9pXhk9ZByFx/9M
	 DTUquHiXmp99BCZv1Y/FJMvSXjUKZLfTwE5Q8Y2Gj+09b0y1yHfSog6Z740t3kJrs2ZWG
	 uTFuUXoaYoAu8xUKj3efg9ChdJWFEJxO2vxCVuI7DMTBj5q1lykO6fIxomzq6A9Uwm+6i
	 7MRkBEVFxHo+PtNdNKTITsvKAeg7iAm+foULMgqiWwi0DVq2hPQDFpUZUNeEqJM6Y7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hA8vqIFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8761606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 18:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hA8vqIFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6721F000DA;
	Fri, 18 Dec 2026 18:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617823;
	bh=N/CEEwkJPR21+0cTdFBC8npqedvFQlMcmzmZSD0/n7Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hA8vqIFoZRKp39pwpgYYufIVAB3z5vRdqj3G/GTDmQf6o6UOyWfu1ubTcs2Xp3ma1
	 dZc5Z6NcMdZx51gFG88f/8xcW24yDU0NRXewrLtT1/9PVgPWwg/MMY/pJyFEBsmYpF
	 2qWvEtt9V08BVryCR7RsQBJIV9PgLWndsOGxFUSZpm0NK26sUfcAiZQcblZKp9nrKx
	 58gw3LFMo+ShL8cNlNWnjstM4fky1/TuFhMk3SnPaAv0kNfU/4DLa/qQMMi/ZbOfA5
	 AoLiDwozfngdyVUN0npoqcUUjYYqRsoq8uwbxvctMXuBjVNYDRAbt8tNTEcorkXmcS
	 Wq3XzsjZ5vMWQ==
Message-ID: <sashiko-outbox-278369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v6 15/15] selftests: mptcp:
 userspace: clear local address entries
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-15-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
 <20261218-mptcp-pm-userspace-id0-case-v6-15-97023dab5c3e@kernel.org>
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
Date: Fri, 18 Dec 2026 18:17:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: unguarded rem id 23 breaks old kernels in
  userspace_pm.sh
--

commit 4af562a90e271165099315a91883b8419d87b912
Author: Geliang Tang <geliang@kernel.org>

selftests: mptcp: userspace: clear local address entries

This patch explicitly removes local address ID 23 after destroying each
subflow in test_subflows() and test_subflows_v4_v6_mix() in
userspace_pm.sh.

> diff --git a/tools/testing/selftests/net/mptcp/userspace_pm.sh b/tools/te=
sting/selftests/net/mptcp/userspace_pm.sh
> index 30a809752d1bb..8ba35f8a02f02 100755
> --- a/tools/testing/selftests/net/mptcp/userspace_pm.sh
> +++ b/tools/testing/selftests/net/mptcp/userspace_pm.sh
> @@ -603,6 +603,8 @@ test_subflows()
>  	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$A=
F_INET" "10.0.2.1"\
>  			      "10.0.2.2" "$client4_port" "23" "$client_addr_id" "ns1" "ns2"
> =20
> +	# Clear the local address entry: not announced, no RM_ADDR sent
> +	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server4_token"
>  	# RM_ADDR from client to server machine
>  	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
>  	   "$client4_token"

[Severity: Low]
Will this unconditional pm_nl_ctl rem id 23 call (and the six other
identical calls in test_subflows() and test_subflows_v4_v6_mix()) emit
netlink errors on older kernels?

On kernels without commit "mptcp: pm: userspace: keep addr on subflow
destroy", destroying the subflow already deletes local address ID 23.
mptcp_pm_nl_remove_doit() then returns -EINVAL, causing pm_nl_ctl to
print netlink error diagnostics to stderr seven times per run.

Conversely, because the exit status is ignored and there is no check
with mptcp_lib_fail_if_expected_feature, a regression where dsf drops
ID 23 would go undetected under SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=3D1.

Wrapping these seven calls in a helper matching userspace_pm_has_addr()
from commit "selftests: mptcp: join: explicitly remove userspace pm
addresses" would keep older kernels clean and enforce the new behavior
when all features are expected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-mptcp-pm-u=
serspace-id0-case-v6-0-97023dab5c3e@kernel.org?part=3D15
