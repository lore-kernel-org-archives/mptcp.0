Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613808;
	b=G9nph3h+zb6Rxp8tUegM5wTF4kAp0Uz6EbPMmx6XnvpG388i51T5093BhOoj7OAQtPaI
	 PCLvUNP0pMvlKfG1XlDZaxknhLxudhhyR4spi7Ryw+//GyQAsF7085XI6oBlCb5noqqZ6
	 PRSIWAl2kjKOze1Z6zKo6q/ITQTaeEgWGVkBWwJpu5KHCkoq9OK0Pq9lQi4p0Q/DL6FC6
	 eohS+YyeZJXvcTZrTj7Izv1SXVZ92feqyHRbgbrOh2vzGbEoUIxXol9EtDfSK5RALhuHS
	 JYZ/yxM3Pj1F0bAcHHTC4vM1SRCu22xM7GQOA0X8coQR9eGFIcvOgpAmsPrsegjsU5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9C/aKtSQb/g7zCTU0upoVg+xO0kMjqlRie5bOTex2xE=;
	b=CwUwnsrSKSZagXVZ7l/DOEsnQtVn4Z5VHj8dRG3PTSltRM06e8H9wC5evnKu2y+OojJr
	 3fguWBPavL64NkRfpbqogeTj2V486IUbsxB0n7EjJaDLb68VUNEUeQlI8v9FNCIcmbRvw
	 JwItEPdZrQ4uaLgHNpnGVQBzRXqkSXMl1zd+sLVnMPJ/Tq+RkMUGb6ITWeBOSj+8IOvFo
	 EKhjsu+NAsCTiaAwjyxXtBn5DlcbSSBdp/OsbDd1y3e3V95xyHeryjaDxrzAPm2ogAHwz
	 wURtEvBI9AudTIXD/odd2itinKlsHHC/xx0V7OBbIVfvcq+2agAfc0adpox4gdiTBvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rg5uYnEn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086BD606A32F;
	Fri, 18 Dec 2026 17:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rg5uYnEn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBB41F000DB;
	Fri, 18 Dec 2026 17:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613807;
	bh=9C/aKtSQb/g7zCTU0upoVg+xO0kMjqlRie5bOTex2xE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Rg5uYnEnLKsPTna1YfShWLYM1zwHEelIuRsZv1Kf3PMihiqVbGVC3hf6UljwSWmnl
	 ZvuUD7oOkLHvOah36n2ShP4XcCWT/BAbuFoQJUMQaShGqRGhVVRtlyyfXSl82H2pn+
	 AIGfzHMAFS6NRXyzUu+n84OGt/Z+tbu87jrBH8DbydRpkXHwOA4C6ZsIhkIy5w3odb
	 1G1+haHJJXxpXOsWq5YOBSPkDnxITAF7zNxKrLZQSmilDm8c3TNETtIpYj4HbCy7wI
	 hW/+Ht5wK6j+XKzhrRSDj6DvyAifv13SXMcRij0TAA1pZ05PXmvFA/cvAV980v/D1U
	 sEI2NeEy38Clw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32CE1392ECED;
	Fri, 18 Dec 2026 17:10:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] mptcp: pm: keep port-specific endpoints from
 becoming
 ID 0
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179761380601.1392338.6664678899632939006.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 17:10:06 +0000
References: <179654229702.483753.14916978481562491065@skku.edu>
In-Reply-To: <179654229702.483753.14916978481562491065@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kalpan.jani@mpiricsoftware.com,
 wpasupplicant.patchew@gmail.com, sashiko-bot@kernel.org,
 netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org, mptcp@lists.linux.dev

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun,  6 Dec 2026 17:03:02 +0900 you wrote:
> The in-kernel path manager can classify the endpoint linked to the initial
> subflow as ID 0 even when that endpoint has a nonzero port. The resulting
> port-bearing ID 0 ADD_ADDR is stored with that port, but ID 0 removal looks
> for the required portless form. The stale announcement then makes a later
> announcement hit the warning in mptcp_pm_announced_alloc().
> 
> Normalize MPC endpoint lookups to port zero, and only rewrite an endpoint's
> ID to 0 when its port is zero. This prevents the invalid port-bearing ID 0
> entry instead of making removal accept it.
> 
> [...]

Here is the summary with links:
  - [net,v2] mptcp: pm: keep port-specific endpoints from becoming ID 0
    https://git.kernel.org/netdev/net/c/f35ff5412227

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


