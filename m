Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905799;
	b=YasDpB3m4yuI0ySmmsOkJlxit2+wx427SdnUDh5EIJIaPlJo5K8vsVITE9gnJt095Kqa
	 i7GsmTfdoNPrqZNdBXeV0OO1Wr1EreJ3X8JKHWifZBefN5TV+7NkEaS9DsQ/IsthdvrBG
	 lp2V8Z9o+t3T/1dNuBcA7wBXnQeFUSTB6lcVOKgVvrsSsxKECNg2HPK0lrBxAPyIE54kx
	 DJ8ivhfmWYGbr8zm70GmAj6JJphJEhyxeKvW0CAXDDs8UbsQqje0wgJNbgKr9FNdNGErG
	 DaRIbDAHlQzW9XVHIQeaKtGfpe+i0/waa++SA1qodS+Ao2tWf7cC00/FS04ucSPS6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kq3DAIdC7rWBmV7IqbCRBtEIpSTqeoxduHRUxquUwMg=;
	b=BvzEZAOgVHS8600B0eBdvsGtuKYqP2ldLij3+/pDxIr0m68fdiTtprYomHHLKvXh67Av
	 8Uwk9MHoI0AYrNXn7ci2YDuze7i4Ciz9vvzXrRRG4SNDufoBnljB/IEw+MqE6k7n9nC/X
	 v+n78gzTGj77THuhVOIkrLcw+j25kjunnuQbtQHaeKGC/Se3qemgT5d1dmyhq+CCBFTGd
	 e1SSffvzMiEBNCl3ykHHsteI5y0b55Ud9izBMpqrLFuSkEYzQeIsNfmhwAtsC6L+yQIoX
	 deRtvc4GYI5UiGWKcUigGpA/FxfGTOBfn7FB+SE/C2pte3+HDqwvHXCS+wbHStqceCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WryFKJJD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF3C606A329
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 12:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WryFKJJD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76AF91F00A11;
	Thu, 10 Dec 2026 12:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905799;
	bh=kq3DAIdC7rWBmV7IqbCRBtEIpSTqeoxduHRUxquUwMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WryFKJJDvveOTVMi8+uG/2Hp1o7t84XoqCuJS3zr7VX/k68FVnpuBnWXf/sDfmMX9
	 vd+U0FL3cdIyfElyUJP8IRl9dmzsbTy6wH21zpgJFYufd/2SMQQx2tuK1jDNoWPdEK
	 wUp896dPAOAcbJeZL42HlpTSRCvTppSaSd7uDwgmvtRiFOZuF9vg1qQrOBX4QjLByi
	 Q4AskfND24Nn2yLVYNyGRdQKsBzNSqOKSQ0Ov7eXHLqmZaq/Brrfx2PI9Pktvul6r0
	 7qPrLcwJGJTWk6eE5YQ0s7LbKjIlWhLa1mqwZaac8BOXxBiVYlZNqIrS0TgUCqeEUn
	 mJABiLmcI1XOw==
Message-ID: <sashiko-outbox-261038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 3/9] mptcp: start close timeout on initial sf
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-3-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
 <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-3-60e7d20d3bb6@kernel.org>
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
Date: Thu, 10 Dec 2026 12:29:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: unlocked read of msk->first closing bitfield in
  __mptcp_close_ssk()
--

commit 4274b8ead06ff8188b0473277df114c056e522da
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: start close timeout on initial sf shutdown

This commit starts the MPTCP close timeout timer in __mptcp_close_ssk()
when only a shut down initial subflow remains in the connection list and
the timer is not yet running.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 5493f8ec7f317..79fcebefcea53 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2756,6 +2756,14 @@ static void __mptcp_close_ssk(struct sock *sk, str=
uct sock *ssk,
>  		} else {
>  			mptcp_start_tout_timer(sk);
>  		}
> +	} else if (list_is_singular(&msk->conn_list) && msk->first &&
> +		   mptcp_subflow_ctx(msk->first)->closing &&
> +		   !inet_csk(sk)->icsk_mtup.probe_timestamp &&
> +		   sk->sk_state !=3D TCP_CLOSE) {
> +		/* The initial subflow has only been shut down, and its later
> +		 * close will be ignored: start the close timeout now.
> +		 */
> +		mptcp_start_tout_timer(sk);
>  	}
>  }

[Severity: Medium]
Does reading mptcp_subflow_ctx(msk->first)->closing here introduce a data
race on the subflow bitfield?

The closing bit shares a u32 bitfield word in struct mptcp_subflow_context
with subflow-lock-protected flags such as map_valid, as established by
commit 7538fa33bb2f ("mptcp: fix subflow bitfield misuse").  At this point
in __mptcp_close_ssk(), only lock_sock(sk) is held, not msk->first's lock.

When closing a secondary subflow on a two-subflow connection, removing it
from msk->conn_list leaves msk->first as the sole active subflow, so this
branch reads msk->first's bitfield while softirq can modify sibling bits:

CPU0                              CPU1
__mptcp_close_ssk(sk, ssk, ...)
  list_del(&subflow->node)
                                  bh_lock_sock_nested(msk->first)
                                  get_mapping_status()
                                    subflow->map_valid =3D 1
  mptcp_subflow_ctx(msk->first)
    ->closing  <-- data race on bitfield word

Checking mptcp_subflow_ctx(msk->first)->close_event_done instead would
avoid the data race, since close_event_done is a standalone bool protected
by the msk socket lock and is the flag mptcp_close_ssk() checks to ignore
later closes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-net-mptcp-=
misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org?part=3D3
